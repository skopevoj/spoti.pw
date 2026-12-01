// Home redesign: only the normal music sections stay. Everything AI/DJ is removed: the interactive
// prompt card, the DJ shortcut, DJ shelves/cards, and DJ/AI headings or entries.
//
// This page's allow list is deliberately strict. Unknown server sections are dropped too.
#import "Core/SGCore.h"
#import "Redesigned/Kit/SGRKit.h"
#import "Home.h"

typedef NS_ENUM(NSInteger, SGRHomeKind) {
    SGRHomeKindPending,
    SGRHomeKindKeep,
    SGRHomeKindDrop,
};

static char kCollapsedKey;

static BOOL classNames(Class cls, NSString *marker, NSMutableDictionary<NSString *, NSMutableDictionary *> *cache) {
    if (!cls || !marker) return NO;
    NSMutableDictionary *answers = cache[marker];
    if (!answers) answers = cache[marker] = [NSMutableDictionary dictionary];
    NSNumber *answer = answers[(id<NSCopying>)cls];
    if (!answer) {
        answer = @([NSStringFromClass(cls) containsString:marker]);
        answers[(id<NSCopying>)cls] = answer;
    }
    return answer.boolValue;
}

static BOOL contentNames(UIView *content, NSString *marker) {
    static NSMutableDictionary<NSString *, NSMutableDictionary *> *cache;
    if (!cache) cache = [NSMutableDictionary dictionary];
    return content && classNames(object_getClass(content), marker, cache);
}

static BOOL isSection(UIView *content) {
    return contentNames(content, @"Home_EvoPageImpl13HomeStructure");
}

static BOOL namesContainAIOrDJ(UIView *view) {
    if (!view) return NO;
    NSString *name = NSStringFromClass(view.class);
    NSString *identifier = view.accessibilityIdentifier ?: @"";
    if ([name containsString:@"DJ"] || [name containsString:@"AI"] ||
        [name containsString:@"Interactive"] || [name containsString:@"Prompt"] ||
        [identifier containsString:@"DJ"] || [identifier containsString:@"dj"] ||
        [identifier containsString:@"AI"] || [identifier containsString:@"ai"] ||
        [identifier containsString:@"Interactive"] || [identifier containsString:@"Prompt"] ||
        [identifier containsString:@"interactive_entrypoint"]) return YES;

    __block BOOL found = NO;
    SGForEachView(view, ^(UIView *subview) {
        if (found) return;
        NSString *subName = NSStringFromClass(subview.class);
        NSString *subIdentifier = subview.accessibilityIdentifier ?: @"";
        if ([subName containsString:@"DJ"] || [subName containsString:@"AI"] ||
            [subName containsString:@"Interactive"] || [subName containsString:@"Prompt"] ||
            [subIdentifier containsString:@"DJ"] || [subIdentifier containsString:@"dj"] ||
            [subIdentifier containsString:@"AI"] || [subIdentifier containsString:@"ai"] ||
            [subIdentifier containsString:@"Interactive"] || [subIdentifier containsString:@"Prompt"] ||
            [subIdentifier containsString:@"interactive_entrypoint"]) found = YES;
    });
    return found;
}

static void logOnce(NSString *what) {
    static NSMutableSet<NSString *> *logged;
    if (!logged) logged = [NSMutableSet set];
    if ([logged containsObject:what]) return;
    [logged addObject:what];
    SGLog(@"redesign home: %@", what);
}

static SGRHomeKind gridKind(UICollectionView *grid) {
    if (grid.accessibilityIdentifier.length) return SGRHomeKindDrop;

    // Remove the DJ from the shortcuts grid while keeping normal shortcut tiles.
    for (UIView *cell in grid.visibleCells) {
        if (namesContainAIOrDJ(cell)) {
            if ([cell isKindOfClass:UICollectionViewCell.class]) {
                cell.hidden = YES;
                cell.accessibilityElementsHidden = YES;
            }
        }
    }

    UIView *cell = grid.visibleCells.firstObject;
    if (!cell) return SGRHomeKindKeep;
    return contentNames(cell.subviews.firstObject, @"Home_AnchorsAndShortcutsKit") ? SGRHomeKindKeep : SGRHomeKindDrop;
}

static SGRHomeKind stackKind(UIStackView *stack) {
    if (namesContainAIOrDJ(stack)) return SGRHomeKindDrop;
    for (UIView *part in stack.arrangedSubviews) {
        if ([NSStringFromClass(part.class) containsString:@"Discovery_DJElementKit"] || namesContainAIOrDJ(part)) {
            return SGRHomeKindDrop;
        }
    }
    return stack.arrangedSubviews.count >= 2 ? SGRHomeKindDrop : SGRHomeKindPending;
}

static SGRHomeKind kindOf(UIView *content, NSString **rootName) {
    if (namesContainAIOrDJ(content)) {
        *rootName = NSStringFromClass(content.class);
        return SGRHomeKindDrop;
    }

    UIView *root = content.subviews.firstObject.subviews.firstObject;
    if (!root) return SGRHomeKindPending;
    *rootName = NSStringFromClass(root.class);

    if (namesContainAIOrDJ(root)) return SGRHomeKindDrop;

    static Class shelf;
    if (!shelf) shelf = NSClassFromString(@"_TtC16Home_CarouselKit29TouchCancellingCollectionView");
    if (shelf && [root isKindOfClass:shelf]) return SGRHomeKindKeep;
    if ([root isKindOfClass:UICollectionView.class]) return gridKind((UICollectionView *)root);
    if ([root isKindOfClass:UIStackView.class]) return stackKind((UIStackView *)root);
    return SGRHomeKindDrop;
}

static void collapse(UICollectionViewCell *cell, CGFloat natural) {
    UIView *content = cell.contentView;
    objc_setAssociatedObject(cell, &kCollapsedKey, @(natural), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (content.autoresizingMask & UIViewAutoresizingFlexibleHeight) content.autoresizingMask &= ~UIViewAutoresizingFlexibleHeight;
    CGRect frame = CGRectMake(0, 0, cell.bounds.size.width, natural);
    if (!CGRectEqualToRect(content.frame, frame)) content.frame = frame;
    if (!content.hidden) content.hidden = YES;
    if (!cell.clipsToBounds) cell.clipsToBounds = YES;
    cell.accessibilityElementsHidden = YES;
}

static void expand(UICollectionViewCell *cell) {
    UIView *content = cell.contentView;
    objc_setAssociatedObject(cell, &kCollapsedKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    content.autoresizingMask |= UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    content.frame = cell.bounds;
    content.hidden = NO;
    cell.clipsToBounds = NO;
    cell.accessibilityElementsHidden = NO;
}

%hook _TtC12Element_List18CollectionViewCell
- (UICollectionViewLayoutAttributes *)preferredLayoutAttributesFittingAttributes:(UICollectionViewLayoutAttributes *)attributes {
    UICollectionViewCell *cell = (UICollectionViewCell *)self;
    UIView *content = cell.contentView;
    if (!isSection(content)) return %orig;
    CFTimeInterval began = SGRHomeProbeBegin();
    UICollectionViewLayoutAttributes *result = %orig;

    NSString *rootName = nil;
    SGRHomeKind kind = kindOf(content, &rootName);
    BOOL collapsed = objc_getAssociatedObject(cell, &kCollapsedKey) != nil;
    if (kind == SGRHomeKindDrop) {
        collapse(cell, MAX(1, result.size.height));
        result.size = CGSizeMake(result.size.width, 0);
        logOnce([@"dropped AI/DJ or unsupported Home section: " stringByAppendingString:rootName ?: @"unknown"]);
    } else if (kind == SGRHomeKindKeep) {
        if (collapsed) expand(cell);
        logOnce([@"kept normal Home section: " stringByAppendingString:rootName ?: @"unknown"]);
    } else {
        logOnce([@"AI/DJ section still pending: " stringByAppendingString:rootName ?: @"no root"]);
    }
    SGRHomeProbeEnd(SGRHomeProbeSections, began);
    return result;
}

- (void)layoutSubviews {
    %orig;
    NSNumber *natural = objc_getAssociatedObject(self, &kCollapsedKey);
    if (natural) collapse((UICollectionViewCell *)self, natural.doubleValue);
}

- (void)prepareForReuse {
    %orig;
    if (objc_getAssociatedObject(self, &kCollapsedKey)) expand((UICollectionViewCell *)self);
}
%end

BOOL SGRHomeSectionCollapsed(UIView *cell) {
    return objc_getAssociatedObject(cell, &kCollapsedKey) != nil;
}

%ctor {
    SGRedesignForceFlags(@"home", @{
        // AI/DJ interactive entrypoint
        @"ios-home-evopage-impl.interactive_entrypoint_enabled": @NO,
        // DJ card and beta badge
        @"ios-home-evopage-impl.dj_mdc_beta_badge_enabled": @NO,
        // Hide AI/DJ-related Home modules if Spotify exposes separate flags
        @"ios-home-evopage-impl.dj_enabled": @NO,
        @"ios-home-evopage-impl.dj_mdc_enabled": @NO,
        @"ios-home-evopage-impl.ai_enabled": @NO,
    });
    if (!SGRedesignedUI()) return;
    %init;
    SGRequireClasses(@[
        @"_TtC12Element_List18CollectionViewCell",
        @"_TtC16Home_CarouselKit29TouchCancellingCollectionView",
    ]);
}

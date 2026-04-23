# NotchNookIsland - 动画优化产品需求文档

## Overview
- **Summary**: 优化NotchNookIsland应用的动画效果，使其更加流畅、自然，符合用户期望的交互体验
- **Purpose**: 解决当前动画僵硬、不协调的问题，提升用户体验
- **Target Users**: 使用NotchNookIsland应用的macOS用户

## Goals
- 优化鼠标悬停时的展开动画，使其线性平滑
- 优化鼠标离开后的折叠动画，使其响应快速且有收缩动作
- 改进右侧律动动效，使其更加生动自然

## Non-Goals (Out of Scope)
- 不改变应用的核心功能
- 不修改应用的布局结构
- 不添加新的功能模块

## Background & Context
- 当前应用的动画效果存在僵硬、不协调的问题
- 用户反馈动画体验不佳，需要优化
- 应用使用SwiftUI和AppKit构建，运行在macOS 13.x及以上版本

## Functional Requirements
- **FR-1**: 优化鼠标悬停时的展开动画，确保线性平滑
- **FR-2**: 优化鼠标离开后的折叠动画，确保响应快速且有收缩动作
- **FR-3**: 改进右侧律动动效，使其更加生动自然

## Non-Functional Requirements
- **NFR-1**: 动画效果要流畅，无卡顿
- **NFR-2**: 动画响应要及时，符合用户预期
- **NFR-3**: 动画效果要在不同macOS版本上保持一致

## Constraints
- **Technical**: 使用SwiftUI和AppKit，运行在macOS 13.x及以上版本
- **Dependencies**: 无外部依赖

## Assumptions
- 用户使用的是带有刘海屏的MacBook
- 用户期望的动画效果类似iOS上的灵动岛

## Acceptance Criteria

### AC-1: 展开动画线性平滑
- **Given**: 应用已启动，灵动岛处于折叠状态
- **When**: 用户将鼠标悬停在灵动岛上
- **Then**: 灵动岛以线性平滑的方式展开，动画过程自然流畅
- **Verification**: `human-judgment`
- **Notes**: 展开动画应该有一个明显的过程，线性且平滑

### AC-2: 折叠动画响应快速
- **Given**: 灵动岛处于展开状态
- **When**: 用户将鼠标移开灵动岛
- **Then**: 灵动岛立即开始折叠，响应快速，折叠过程有明显的收缩动作
- **Verification**: `human-judgment`
- **Notes**: 鼠标离开后应快速响应，折叠动画可以有一定时间，但响应必须及时

### AC-3: 律动动效生动自然
- **Given**: 灵动岛处于折叠状态且媒体播放器正在播放
- **When**: 媒体播放器播放音乐时
- **Then**: 右侧的律动动效生动自然，有动态变化
- **Verification**: `human-judgment`
- **Notes**: 可以使用类似CSS的动画效果或动态变化颜色的图标

## Open Questions
- [ ] 是否需要为不同的macOS版本提供不同的动画参数？
- [ ] 律动动效的具体实现方式是使用CSS动画还是动态图标？
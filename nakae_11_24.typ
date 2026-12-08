#import "@preview/touying:0.8.0": *
#import themes.university: *

#import "@preview/physica:0.9.8" : *

#set text(font: "Yu Mincho")

#show: university-theme.with(
  aspect-ratio: "16-9",
  // align: horizon,
  // config-common(handout: true),
 config-info(
    title: [11/14発表],
    author: [中江悠太],
    date: [2026-11-14],
  ),
)



#title-slide()

= 7章つづき
== ベクトル信号の場合
$
  Gamma = 2 abs(braket(phi_1,H_V (omega_(0 1)),phi_0))^2 = 2 gamma^2 S_V_(01) (omega_01) times abs(braket(phi_1,sigma_V slash 2 ,phi_0))^2
$
ベクトル信号$arrow(V)$を考えると
$
  Gamma = 2 sum_i abs(braket(phi_1,H_V_i (omega_i),phi_0))^2 = 2 gamma^2 S_V_i (omega_i) times abs(braket(phi_1,sigma_i  ,phi_0))^2
$
- $sigma$はパウリ演算子
- $omega$がx,y,zに依存..?
- もし重ね合わせ状態の場合$V_x,V_y$はそれぞれ量子ビットと同じ位相で回る信号と直交する信号となる

== ベクトル信号の場合
- 様々な状態に対して緩和レートを測定することが可能
- 複数の量子ビットが使える状況ならさらにrelaxation of higher-order quantum transitionが測定できる

#figure(caption: none)[
  #image("assets/image-6.png")
]

== $T_1$緩和
$ket(0),ket(1)$の間の遷移レート
#figure(caption: none)[
  #image("assets/image-7.png")
]

$
  T_1^(-1) = Gamma = 1/2 gamma^2 (S_V_x (omega_0) + S_V_y (omega_0))
$
- T_1は長いので一般に高感度な測定に使える
- $omega$を掃引することで$S_V_bot$を測定することができる
- 実際に様々な応用がある

== $T_2$緩和
重ね合わせ状態$ket(plus.minus)$で同様の測定。ラムゼー測定に対応する。
#figure(caption: none)[
  #image("assets/image-8.png")
]
$
  (T_2^*)^(-1) = 1/4 gamma^2 S_V_bot (omega_0) + 1/2 gamma^2 S_V_bar.v (0)
$
- 基本的にノイズは低い周波数の成分が大きく、結果として$V_bot$の項は無視できがち
- 動的デカップリングを考えたときの緩和時間は$T_2$と表記される

== ドレスト状態
共鳴周波数のドライブがある場合
- $ket(plus.minus)$にはラビ周波数$omega_1 (<<omega_0)$のエネルギー差があるように見える
$
  (T_(1 rho))^(-1) tilde.eq 1/4 gamma^2 S_V_bot (omega_0) + 1/2 gamma^2 S_V_|| (omega_1)
$
- 単に$y(t)$に$cos(omega_1 t)$が入ったと考えてもいい気がする
- $T_1$測定では測れない低めの周波数の測定で便利

#figure(caption: [測定できる典型的な周波数])[
  #image("assets/image-9.png")
]
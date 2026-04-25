import '../models/product.dart';

/// 03 Home (Refined) — product row images from Stitch HTML export.
const kHomeHeroImageUrl =
    'https://lh3.googleusercontent.com/aida-public/AB6AXuAZ24iF7fIcis2LBOowbqyRutB7NPvWuIgbSTnqRu9hRrzVb99mbS5hEz6Aqy2XE_vNP6KR6fq-UokMGmGkc__pfotZYleslRNSougT4_n5Zs2NkyLd0ik4IcUpdtE5BHN2AFK65-ONRpx-xsu1eGgAsTxZVPZAFrxZMs_DnhHXFOk0X20ml1viONl3EHCZyGUn0BAANVI1SwhYUXVhZ3mUPeWiX_GhYL2v1t9zAw6zNBDvDgikFqEHpWHla42XAgwKgAsgB9oykW8';

const kHomeArrivalShowcase = <Product>[
  Product(
    id: 'home_a1',
    name: 'Eclipse Chrono',
    category: 'Watches',
    price: 4250,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCdM_IYJdXxAgePApj8kxdaWYupAtFDKywImQnAU66cEdC3V8kv7gwUtyEf66RKMGKVkHoN0oFNvXmHMPymxqLUFQJUktRum-UKgviA-hq8ChtTULXu-uy98LaOpirMtsag1unszDw8JYYCwuxqs6pIrE3aHpTkuX4KVtRYT3i_VPquYHxocIs5G0EA2elhdtXfzUcANK71HdOB7OF6bs_tCUqZcg9ba4aADcGN67V3NjtgutPaDfdCk_06B9Ook8bW9NR-r8pBF2M',
    description: 'Limited release chronograph — curated for the modern minimalist.',
    rating: 4.9,
  ),
  Product(
    id: 'home_a2',
    name: 'Noir Bucket Bag',
    category: 'Handbags',
    price: 2800,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDtMQqbemwQ_bSj2fVKdnhBKP1mQLamCYESetBeRt8zQAA00cYdwcR28PudFUSwMnynbVREN0WjYr1VR8de_GxMM4cpsF9Gyrv_NUmHb-BO3cwPu3Mfnhvj7L0h9MrCApDYJ3pGNrHYBo46h7E2N_j6BMVyfa4dq9335PoC7BAUldA0JujzduGzVAm8uCxMf0UG83DDgXY9jJBr1ulY5VMxgw_87PtvfRTijs7YswFnGCXbtQUPCVfVuRr_qW6Qqftoxj2PFdC4K30',
    description: 'Italian leather silhouette with minimal hardware.',
    rating: 4.8,
  ),
  Product(
    id: 'home_a3',
    name: 'Vortex Ring',
    category: 'Jewelry',
    price: 1150,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuC0cA03n7DsxazwkruxwSkq_r0Js1VXV2Iw4e5pFMpJClfWRkA5chUjjzNB6ieBRywtiwcREre4rB1c4YQoHCPFBCu79SeTmipeXJ4ApKpkYgUqlAscw9fA4x5w0S3M4X-rzz-nuuxvj1-asfO5SO8_A8Ub2gcCpgcivjaMv7H5SUDmgBskC0gl38FOajuL6cV3LUTXzNqxv5Yy4XfJgjef-ZgbkbTA8ppu_gn7YJlXYcHh3dsIA0UpiVgDcXVFB5pmT6ZZWYL6bSY',
    description: 'Sculpted gold ring — editorial finish.',
    rating: 5.0,
  ),
];

const kDeptWatchesUrl =
    'https://lh3.googleusercontent.com/aida-public/AB6AXuC2BvzZntoda3OkUnNBv7-cbgVliGJO46tC4wFK7UXuKy8PtioSANqAX8zvF70aH-CbAUggc6b3PpyjtIdApw7F6MqwqGQ5j1wYmxn5DiLUKWj2wFMGedmPLfHihygowFG2LX6FlHfMciWKDQjzrdNodJT7krXMpS_voC9bWi34iicsX-jfBqvgZmRelvG9-GS8Qr0YNv0ma0rsT1NmWmqlr8IyPdP8GhX2FhtPkHa7qrsKipYepe1qzkA2RnVIzvAgrQl5FATcVsM';
const kDeptHandbagsUrl =
    'https://lh3.googleusercontent.com/aida-public/AB6AXuCUYXrnOcvBrDtxlWfkHtTLGgHIz52HhJ_4V_aQCZyB8N17vM7MJxFZyom2jg_haDX_pTi7n7IGJjV-VVUX1zyQLh_zEA6psDhu0c2yECEACM7IXT8yA9CBsphRrNZuyKHYwFJf6gU_9jJ0z4KswLO0QKa_ASimh5TKAHQtjekojMn-lY2YEeGfTBW9VvtPvXjdhda9KPD4uNjgyyjk7t7_7AuOyWyFmUwXDgFlVbARdj360Eb9R2durdcfb2OYs-TM-V2TNKCuQmQ';
const kDeptJewelryUrl =
    'https://lh3.googleusercontent.com/aida-public/AB6AXuD8-maWBFNcA4iLtzOqPfDRVUeYEcFzjue33gwBya-RN8XOCbzsoiUDqqfLBFU_mAaQ8d6Z_FBkGSvGsEQzUtr5Ptl2ChmrS0h1t1XgaX0ug5pa3YH49u1r4lVY64uMPOaV9RKeckVt-6IZmhDhALjTncnY6KpJtgq078fpf8gmQwcd8EIWSqP2bp3jT9WZ0b5DWis-dbKNDekg8yTfSXWcPw23rlJOP7O2J97W0fuzo5ogNu0wfSlLNqAwN7ItJ3qyiSWdzGA5__4';

const kTrendAvantUrl =
    'https://lh3.googleusercontent.com/aida-public/AB6AXuCdfZ0yPbX6gpWTohUBIKcbJLndN32FaRvdLSIeJJYA5bH-yGRhKVTsclZPo6S7q4e4RcFpyL4FIlfGq_knIo-i4boKbjTZCSH3JzxBnmN4WuGei_XOaOgD1AZTO7wGGmwYJKPL-Olc8NPWofSws8SkfTmFf3W850oVkquM9itQkYMHzl9psulZ1oziSgMhErS_zDrRDwNjadWHZ2X1LOf2vgBQ60-0ze-Qk3LGD3TWZyhlaBsK1V3f85sZ6kbM1ZaGQtVLhfm_xRE';
const kTrendExecutiveUrl =
    'https://lh3.googleusercontent.com/aida-public/AB6AXuA3iGItGInm3Hz7lvI5jFdYGWXKC2bwNnAAuxYk9tE2B2CA7_o3D_c9_pxgIOSzQQq7_ftoYSdIF3XgVnnUEGmTOL5VFo2XNVFqUxVziSreQAA6zPhxYFGxFWeFun3t5iRyuqYQkxfTZWcZxn1Hs83p7zJqgPhwpIOqG4pWb9vBU95FSx50vsbA4LYVLC7a-2SUFeH9ICGos-Vfw320ZTlx-ltYvYP2xb2EZ36vb4ajy1IBOMzK7EUo7NUtOWYqsUPY8-LsTV1haEE';

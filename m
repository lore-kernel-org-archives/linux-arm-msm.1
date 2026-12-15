Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318809;
	b=FESTfcFb0YuDnCBcwm6c1H6MCYB7DLS8mv7E3lKG4LBF3qRacNl1Hi8YPPVy3pRQs9e/
	 13kT/74UBeF8D70hZUWpT5hxBK6uDePr4hcIKQLjAxpYSVz2CjFkLjbz2nzfqAt+tUsXZ
	 HC4LGlYnfe1tYa68avTbfv991YgKl7C1VEWc23zAU/Ml4WoQIlU3VTWiuML609lCzllhp
	 F7ioWRrNyaeX4q2hcaaZNXo5WK50v7ZQ9iLY+FsOqRRZGVaJAhPbkM9EU6HBhvv1CqI2K
	 pQ7/27KTKLIjab09k3F8xwkSi2vy7FNRMykqwYeBGrBlR6jggYc0CWUfD7IOoeBBxXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318809;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=;
	b=4IzSGSJM0CAUwv3DZGyoSvsCUFPym6OdcfYzekR0SDdwfVinK1q6pGlPq5+ye5W5aT71
	 NPmnqN6+P/54mOGuXl8cbYmsLGlJX2wspdhJ/0pU2FfMY3JEckWlNtSZ/cxid3F1rg7gw
	 Q42e1lW85QrE7kGDXhW9az0+c0vAG/wnDJYWJCjKG1Wm43AqhleH//iSuH1FebpTLqI7F
	 5GOHgyZ1RqP0QxBKMRsA/jilKHDFP0u9l3xbFVHhdqfjz+rslPIetTFjNB2BW1kpr94R6
	 1QYRc18XpdgUX2spu5wxaOyVxW4Lc8+ATIos/ocVJcjSwkRsZEm/UBeGoVmw838I1bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLE0E8JA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UsdBg3xn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C5C606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C5C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLE0E8JA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UsdBg3xn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3Geer726361
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=; b=dLE0E8JAomKFSc6E
	mnIPCaoNWjZ6vKPyDSI10jl0bttxeDj/5xQTVskLnFnEMm1rvcUon4148c2Xek1y
	J2UM75yGl7wCPyTDdrfItetJ4Aevt2FJJg3LCj/l63YkbjkqxkrbF03PXLzYmT05
	wuqec4NPQ/wDJNEzfFKQ83JEK3CXknws/o3sfR5Jr2JjH5LSm/+l/f7U5viv9IIA
	y9zAXOJ2HVgheHPNXDzF48r7puhKRoJ0jA8bniwGND9NoIY9lSrJKJThQodWrWN7
	jnlP5rg8QygsMHVg4QX1wTb+yUtWB9e9JTA6inKzLSNk/ocf65Uy2guonyw5Rh9C
	21LJpQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhs91u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso459666a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318807; x=1797923607; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=;
        b=UsdBg3xnHDiOw8MPTBfJf/Wcq4C21HyMyvkqB5+KMKuvXnu7tmh2WNWUk3n/8x9jQx
         kLMFpmfW9b49R+ca9lS4N8lVBNhGed2GWqsry5bD7UxNffMR5kQmy7VDIHWR35zzXnck
         SVqMcigHqxrXmf5FATl20VAScpU197DEzx773NZLZUNYZCs64AOtBr4j0XZrwKmVh1Fr
         L4PFlGmCd+usMY317S6Q1jk0odQrDwkkYFAIGtjrciQAi/1p6u14R3HNKoqShIn+LszY
         ionxJurHsKxfGLMWwesXLHtRTczdQc2xgT07VH4dfMrFN3X9VHt/h0aM/peODeW8j4jN
         7FwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318807; x=1797923607;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=;
        b=t5uVs9hV0Vz6NJKfN9ZvBid0FzMZOWxG/QfoWBVWDSo1opPh2URoB/RrBO0tmrXp5L
         dhoFqLx1B1exMQaPNGe92pzcMczxVzzqwSqeEgJEmqOaeHJU0TY78I42FYu/nOrHU+O6
         K4GUq7wdzIE9G8Uojq5HjpZG4gvDMlF64Kqm5kRrAqyE39+bQfkep4Clznm48cVFA2b8
         4KvB4OW14KVmq8ftVh2pe+iSKvQujyC2X5aTS+ny+jfCWydgd7HubJejyHAm568DCIIY
         Oh15JzDhRq4a9MOOaFDZCebV0WXiu2LBz9R2iZBnAhhJox68AgxI4bh64HornXv3c8We
         IThA==
X-Forwarded-Encrypted: i=1; AL+hErFFSKslZpuWxl5LLrGeVpZJk6SRQIWmwhsBPoOXm0RcnHCLpMHNXWD3k/SQ/LxEoMsdbKALgc82Yw2lEjst@vger.kernel.org
X-Gm-Message-State: AB4q+uHNyZWw2VKKWvX0r+vkhuJoxipo2YrzIrxdL9zx1Ms5mx2P4JZp
	9rGO57EYzA+DTKRfZHwnB/e6Yy2zHIZovfSjIBOQMBYy3E213HP4NkIOmaj9vhygrVmR6YNWXQT
	e5H6fGv/Fwj2tnOqcmbsUyrzBm9Egd9q8A80Vo07AuqCaqDZWDziVLulIPKcXgrgz69CF
X-Gm-Gg: AZFdTZeuD9NWWXUx8cl/FcCJ5ePtfPydXkQpDtrPwlgFMg46N0883lUyh6G1zoK5V2i
	6EG5xeOmO35qLxMTCakqjJc89nsH+yNhBpTqMMl2Q0UYEjSmxVKyxYImWdjt7doEV6MJXod2rRs
	86//6MZ8KxCmUFEAb3UP545eOTjCAc893c5rIHyNn3o+C3Yp0I3eAGXw3ctTlYnPuYGukOt3dKT
	/Vo75IMpOyMh4VqcIfqWzRD/Na7rjJIS0w6Fy1gnjyhHytiOCy2H5rK8E3P0P+gJNZcHq220ef8
	3jbAK0tUDgVO8zTSADeF5NPemyojXxSb47c9HaK5Jl1zH6t7lht1fJevh6ZIa/AzV/L3IIOr8hu
	i6BZJ/D/EyyZbDzDImyyiaKlKdxt5gwvvqQYxlFl/4AYomF6huwj6T39NRqp3ZzNtJwoFOwKX2X
	yP
X-Received: by 2002:a17:90a:c093:b0:3b9:3abb:291e with SMTP id 98e67ed59e1d1-3b93abb2a9bmr230182a91.53.1797318806820;
        Mon, 14 Dec 2026 23:13:26 -0800 (PST)
X-Received: by 2002:a17:90a:c093:b0:3b9:3abb:291e with SMTP id 98e67ed59e1d1-3b93abb2a9bmr230154a91.53.1797318806314;
        Mon, 14 Dec 2026 23:13:26 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:13:25 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:45 +0530
Subject: [PATCH v3 3/4] arm64: defconfig: Enable the Parade PS195 bridge
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-mahua-hdmi-v3-3-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=836;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=FKxQX7UeDzLha6qL3jpfzYSb6NRxwfKHXYHCtkutfMY=;
 b=ZOmfNTUecfnbHHl0i4tpCFvGZ3FicM6Of+Q9yQ/jdFi7r19tiD1WUnkc3XsX/zFttJhQoGNBV
 pZJB1HeA9jeB9KNV7lacKU3x2xcTmj4DpDg2mVWnk74zpbeGTPd+kNf
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX5XfRdPOhPMDI
 fjS1OOQIHQMcWhneRC7blU9UaS/0fonzL7CSQ9S+xHueahOBmNaOGBUj+QjSVVOyeErZsZtD9P+
 P/+zKQPkoNI/z3NG/dSlE3NlGGkiDjIuUZV2gAFTXcFpsS2DN0XQ532z2uEMnlAbMEUKKugHe1l
 FSa6f7i2lhjWYNsYs6sEKyjUVLFMqufdIIowRozc5TZuSeuTpd3sMxxPDWU+DyctQDFXujyD9n3
 0h+jP4FcfvYQj+DcyA5U+7mgTeitA9dgv1G9NUET5qpQa/S3mx6ivsjIyWcCRUOgt20hYKNyeDY
 Htqgtp4ATAkeFOsZNuNprvvIcPNv7L3L8Qle9bN4j8M2J9/++JpU7GRVOKlyWxxcoFZtkAzrBOL
 kLYSI9NfN3kETwEDMmxk+0i8mtS0PuUnuHORZClSyZQvU1nt36xnbr0cYqEENsZuLClv2vvYJPS
 u7u1woZLG9cGpcwoOag==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20e897 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=9THlnupo0N1hDek0eNUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: xKb2dJnyb0_1pKYU3y7hFuzmhD9oZOcQ
X-Proofpoint-GUID: xKb2dJnyb0_1pKYU3y7hFuzmhD9oZOcQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfXyH5IH0zIjBLK
 rb4kArMnoqv1aGgA6EHCHQbo5Jb/s6qyvG8C4WMGxqSyWlOs915dwU+FCpgmN8bWNGIyNkzuG4z
 WT5fD1mJBvX/aR7QLkxHrtI5Urf92Mk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Enable the PS195 bridge driver as a module for HDMI output on
Qualcomm Glymur CRDs family (Glymur/Mahua/Kalambo).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..45c82b7d59f2 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -994,6 +994,7 @@ CONFIG_DRM_LONTIUM_LT9611UXC=m
 CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
+CONFIG_DRM_PARADE_PS195=m
 CONFIG_DRM_PARADE_PS8640=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m

-- 
2.34.1


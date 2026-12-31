Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709940;
	b=oCMQZeO14Ip+sdt1szoS65XuflYCWJQTj69ahoWkX8Kk25CRwCHsN6fn7LH4gj2CsJQJ
	 ObSNABrgYmUMU4vP1owEfaSxUT5F0DqPHOKgRtVEW/Mg0CBHO1JVQTYhz4qBm1ozJqTqo
	 ldnA8kl9vBkWEjMFt0k5CEw6k4OBJMYc9tsy7mzc2zbihboQTvIqoWT/n8IfAPh9jQ3Vx
	 0V3Ielmoe9r6YNRl5Vku5wAd0/9/1abVVpLRHkBi7RBXNeE8vJ1uM0WJl7S0QXC/fn3Cy
	 G1fnkKS8tRVDRueqihejIyC4hwmtRye89Bwtf2Hff6ZAWmXwzYlN0ha05Qhx/quXhcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
	b=k6/a2Vmaj1hkW/AFMcN0bDg6TU3kqz6Xk3Jmy8599p+eWOP+3+3j+JunpFH7TanDtCoZ
	 o167YlEhnHX+3JMEToF5FYv/aK5HeH/JkKDtrj8a1y5K0K5tLEuFSzEl8baj4jEAzBCz1
	 Mgl84HW3UVeVbIxX+NGtqNsWEjCRXLitnQEPyUti4L25ebgqFhhlGX8Bb8xohMH/u6CIu
	 daXfugtOywx2URGnIy+UkWVzypbtI1Uty6wv8V06kEzrK0XBl/y3u4r4fQeg2OoEi+PK6
	 8k6mK2bkZbRFhIj3VhwL52FsfG765NqrVffMAB8VWPG4XpYUVEvIVQM84CM70My7r2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6r9FL60;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Km9SxJHv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE9E606A687
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE9E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6r9FL60;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Km9SxJHv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9V1PS494219
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:39:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=; b=f6r9FL60c7sZezua
	6ZwH1IzFlAYjuDdXF3qNazOAPLiKGP0rt5OHiZsCsjTDRfkmx1RnImn5Rh5f93Et
	j+KRdtAsr2xmvHiNokSTMK5R7mJip+WZ1nTST4BrriwNfrjfDQxrlCCq0Nem1hdq
	S6nxyVv9lW2dgDEWoy3dXXlofp2Hd/PekWyuyFgEiyYiaIuhxJ9BV3W+QVoi8DOr
	5qt7SkQX6WMymIzn/IddUErNpTF3X7Pg57E3gbfc5x0gYRTr+dCY5q60mvdnq5dO
	EwWzlzBK3ppHh5LUWFdCrNFM4I8Ys8ia9p2G8JcXq0HzQwyDBkxK/KyDdJSBiX6j
	Elwh7w==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7grwbr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:59 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce19537cccdso3590962a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 01:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709939; x=1799314739; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
        b=Km9SxJHvZ5BHlKyZRaOrRXR6Db7ONISERZ2BW9PpnVlHmKI3y2zXRyzcYyda0gypYo
         RWmcKOSY+hEdj1y0DWvG4PMgKjbTxuuHpTSJHYla+NAWk0F2Sb58IciL/7mtZnvO4Y9g
         7UQMayThFgnum6dKtg6P+fh986iOWKMvZ32+GRIOUoxjKjfsa1c6vSzuTCBpfYgjI7MG
         EU3MHUYPlRFWZCzDnXBHJ4w3eET69J57bmMYJyf/Sy+EHHJLJU/vY2j2zSDdt+8cyTaI
         QtnZKdV4KmlCMU8/71PhynVI1jz+e6mKTWB4PiV3QkOl0pVR/SRmtc+jg3S//EZDBTw4
         c3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709939; x=1799314739;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
        b=QNDxAHBYnspLNbr4UzWSoK5CpOchSNqo1rUPfuFqRIlIUn3rA936uC/K1S8H6Nv7Hv
         Sp8aWyPBaPH2p+Ws7MPfitMzSH7UfHqGpl6V2qtgs4Dsu6s0BxdcfcQlmigW6SvH9l5D
         ZIUfGq3fsnUvcz2qA1uVFUZyrO4wYFPALGXQd15HiARU5rzP0KkUi+8jmpug+S0OOzLf
         A1MGNE1n+Qjft7bwctk6EdkdpUnxxq0TftUhw3ZAVHAgNgNw1py6By9aVDyZdT4vQH+K
         RYFlYDGS/eED+fzoolxCtvkOksXWsa+R0E2tbsYYNHQEfG8dzMa0RGPQ3H9oykn2SKJc
         lv+A==
X-Forwarded-Encrypted: i=1; AL+hErEXx9uHNjRKCeugwZEfT67kiprUv2f8qxpGrbgFHAcrs3SNsJIYYAJrS0YvALmzV7nWmKxgoIg/pBXPhTxe@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ/Rv4Vovjih/lqMUUOqPwKbtXRvMSMczitr+FxmJxawSeN+iS
	//sHUu1pqSR+R6Dm5vPekJ8xr5qz86JQg8y2/o78C42AhqC8DDUPanQJo1HYo0b59+VbRXaba37
	DS+iRXAhG55uKj95zi7iQiMwG53FGtAmYhxDT6HZreuyKqAHt6H3tMHRo+egWZBF2P9sy
X-Gm-Gg: AZFdTZfPj8qJs7RXp9w5XS9Y8ctST/B/FckI5kDDhiZ367E7uH1n5r5CBpABwQtE+Z0
	8LFhz2hrunebSxE7qKwzPIZGRjstBw1B5SLXTdd1WpHf8k/AK7AaOfcrJ0dsevunWSWMz14qMPQ
	AFP/yb5424v4V4st0Wht/nDy47Rdclfyp6zrXqMN/t2WY7y/9YrA8yw690raOQNA2IVaaX6TrC9
	zwVbG1ygCT3axef2FkmdcucvV06LBPx2q4puqKgLqvUDgt49fSgMnQCLJ1nWOSRxecKtufd7TgR
	d0xykhFgQhy7qBz2yfX7+F75mPEVs4Njb4jukz0rWrdXa21Jg+RlGzLrKPHnW4+3AmTgkt2lvLh
	Xj3yMbRNCHjm+0ArjH0TVh8V4/koGZ46b36I8duOUBXgvXxA2cto/7QQeuqt9EsWEgCrt0XcmI0
	oWlvo=
X-Received: by 2002:a17:90a:608f:b0:3bc:4d10:fbdf with SMTP id 98e67ed59e1d1-3bc4d10fce2mr8684479a91.8.1798709939068;
        Thu, 31 Dec 2026 01:38:59 -0800 (PST)
X-Received: by 2002:a17:90a:608f:b0:3bc:4d10:fbdf with SMTP id 98e67ed59e1d1-3bc4d10fce2mr8684460a91.8.1798709938465;
        Thu, 31 Dec 2026 01:38:58 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:58 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:38 +0530
Subject: [PATCH v3 08/10] iio: adc: qcom-spmi-adc5-gen3: Remove Gen3
 virtual channel macros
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
Message-Id: <20261231-pmic5_gen4_adc-v3-8-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=1334;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=Jl2m+axQ4qeIr5QhuC3w+W2HyNEwsn/BIkkk/jEDfvk=;
 b=tpAOogm2Uf9hwfjBncqeuthMUI2YtWc9ZkKZ7vqR9CoQNQISmiPkTDvrINZZNHHZuRwSE4UqH
 3/sdlMS5tyGDL8/yfZFg6IsI0S+8ZxACovRcLX3cWqnmen1Sx4NyCgN
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXyxxPiy19GkSo
 g80EOSwr7jIWuW3DT6FJ7rlbEEbiOtsZac1+tf95oE7yiiNK5b2UddWrs4THigZkZKqZoWG7Ahu
 KErTJrWhKDXmXQjZ/PgsMUyblTSQpqs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX59xu10Sfpt1v
 0tFQG+IjIwv2s/LfPt7fFFgjTAy2bdVw/lC8+aNGwvPXmTmxtMAJKKoqNBupHZpl9uBP0E6/maf
 E9XbWhLNvPMuMjDwS/tgfpW2HA2iP8zqUPBTzx9BveMC7DvLi5v101HQiAQKDHmrH6xoKj+gIPr
 IK6O3l5cBKrp64IdV2NY+je09xdjtIrPn1O/jJ3vjfHDEOOnS8SZsa2LOwstZ6O6SpnU0sn6QEo
 Q4zs8Yihf3YioB37zPumaU83m+k2Idtv+TUq3rpbWr8aap5LgvjRGxXr7YnFSdlaVO4kHmg5e0t
 pLcDf82v+BrJsD/k1bGWaSqXcbUdtssebssnZCT4NWPa5W9Hzh9gneGsWJ1UJrK9PKKMRg+wrj7
 F6ITlETlnsVbYrp8azeiE/1hdTyHtiUblfZa3x7QyoPy/DNi3JxOh7NBmY5bfrtJgSRBblCeuXo
 S4uxG8nKCVsBe0W4ABQ==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b3622b3 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=YNQv7Wq190UJ8kr6mkwA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: 7n2T7GP6rPA9tbgEHqZ_HwU4vUTyiVPu
X-Proofpoint-ORIG-GUID: 7n2T7GP6rPA9tbgEHqZ_HwU4vUTyiVPu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

Now that the Gen3 virtual channel macros have been replaced with Gen4
macros in both main IIO ADC driver and auxiliary ADC_TM driver, remove
the Gen3 macros as they are no longer used.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 include/linux/iio/adc/qcom-adc5-gen3-common.h | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/include/linux/iio/adc/qcom-adc5-gen3-common.h b/include/linux/iio/adc/qcom-adc5-gen3-common.h
index d3f37d41e03b..ecfc6784a45a 100644
--- a/include/linux/iio/adc/qcom-adc5-gen3-common.h
+++ b/include/linux/iio/adc/qcom-adc5-gen3-common.h
@@ -40,7 +40,6 @@
 #define ADC5_GEN3_CONV_ERR_CLR_REQ		BIT(0)
 
 #define ADC5_GEN3_SID				0x4f
-#define ADC5_GEN3_SID_MASK			GENMASK(3, 0)
 #define ADC5_GEN4_SID_MASK			GENMASK(4, 0)
 #define ADC5_GEN4_BUS_INDEX_MASK		GENMASK(6, 5)
 
@@ -78,10 +77,6 @@
 #define ADC5_GEN3_CONV_REQ			0xe5
 #define ADC5_GEN3_CONV_REQ_REQ			BIT(0)
 
-#define ADC5_GEN3_VIRTUAL_SID_MASK		GENMASK(15, 8)
-#define ADC5_GEN3_CHANNEL_MASK			GENMASK(7, 0)
-#define ADC5_GEN3_V_CHAN(x)		\
-	(FIELD_PREP(ADC5_GEN3_VIRTUAL_SID_MASK, (x).sid) | (x).channel)
 #define ADC5_GEN4_V_CHAN_BUS_INDEX_MASK		GENMASK(14, 13)
 #define ADC5_GEN4_V_CHAN_SID_MASK		GENMASK(12, 8)
 #define ADC5_GEN4_V_CHAN_CHANNEL_MASK		GENMASK(7, 0)

-- 
2.43.0


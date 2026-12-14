Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259085;
	b=2J6sysPRbjrHgkmYFKvT04nXUQCE27euLdqZQ+5wvCdphoH8RgD0Htm/D1cQZChOyi40
	 7/9WjsLPBH60RPw9Mpb5OtyxZWwVQ8+FDrt+Jm7ybmPM7vEIcuD/t6Q0w1lW5QOptRnje
	 k25yRc5cRiJm7KsaucuZ9ON0M9FejM2ksbWW83kTy9AvTdKEDp5OA9/1SRPfs2RqmK3v3
	 WQqpjy7YaTIjC3DM0mDHcCPzRkOrLbU1fQYwoL53M2BaotIkPEkiNDZhFinuXst78l7UK
	 9NX5AQJvjspbaKAlpBc6TuxUnUm9P3v4YDP7cL1Bd4JUu35/ilHZyHotaoG4KOJjZcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rQ03+LcCx/CT+oZ1TkoMoA6auppu6KhisjC/ZOZt0i4=;
	b=LZ0V3MTH8CsygFAyuyWX3b6dVVDbVZfTfwaCIV4bBtrT4uW2QujS1hC4WwXu2sgTr2vd
	 eRgCBrfvSsmxRntL+y1vUbqTTFjUlm/uL0PgcC9YQ+zeiJeK7HkYBddsd2a+/nMs0tKUu
	 yQuqoiqCrKYdUfOnC+nG4B+y0UCjQbv4QgMn1VeBTkGWur17+PLepwCKmIjotyt6pG17o
	 XpoBJI1OqE8asxYitMYczaNnOXPtMibsOLU0rvzj5r9WH1yerRL8Y4X6dLIr/USWOFmy4
	 Vbt4BMhK3DNCWN9NW2TIo8CTgx0X//Wdy/paEzi8sTWB1J/UyIJKw49ikgFSey/gYtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASg9Zhcv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z8pI7O1c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD0C606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASg9Zhcv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z8pI7O1c
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjwre2297412
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:38:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rQ03+LcCx/CT+oZ1TkoMoA
	6auppu6KhisjC/ZOZt0i4=; b=ASg9Zhcv8QqsMdPdml5QOCvtxIf9O8Na8knDS0
	8Pga9Wmo3JoS4hrmXlyaGGAjoqUCwEri7Q/NiZfhJ4bYOOsfrJMlQGoft4+BwI8+
	EfyCu22zBMiZXlkgSZP3Ntt/CiBYPeyxe2TDgyYt9oBG/n+MhPrUBpvVw5KuyAj6
	nAdHs9ZkxwEEDFDyLvsqO2G0DB2UdzBTk41ggs3NVQ2n/QNcx01E1FdoadrDVV3J
	wGn0S335dIjgji7y9FoQSu32IXsQuSMkHn79Z8FLC3Ri+LXQKwXoCIEqORv/jm8U
	6KnnGSvfPDXqEoUgrNRWToMyIB0NJ7gkOVrHNSSAuRmoA56g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu95e0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:38:03 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1ba3fb3d7so701526a12.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259083; x=1797863883; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rQ03+LcCx/CT+oZ1TkoMoA6auppu6KhisjC/ZOZt0i4=;
        b=Z8pI7O1c1qsUV1zYNUc+TIO3QoLb+5UCnrh4zRsWaglOCR0UyiCIlgj/O+i3Xlb7JM
         N1K0CF3HYeNJ8LPNW8BiMeZy4/QLFn34kxUvXd6ya0D9bEzBdczZUYqtU5tGUHwmgUU+
         Q+I9i1ejcEFdxXFr/JiKzUZjxsCQQi1kwY895ROK9LVAOcitPzY+lnKKb89d7xSXAMW0
         200cwXbsrqNeMXPCetd3jZwosTDbylQHtIX/aJw9ecUXbxscE+2DVGEUANnqVUpOQ5Np
         ArEyzCQRUzP+t3thBxReX2SkEQng7tq8TX0ceOd62gAqRENh9o64EsiqLjWBqJBlsIi3
         IBqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259083; x=1797863883;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rQ03+LcCx/CT+oZ1TkoMoA6auppu6KhisjC/ZOZt0i4=;
        b=QqjsGM2NORgqk2kmSOm7pqb3Uw/UAO0gg3NYIpsplVKW6Q9pCHU4kFiUoe1MV3YdQj
         z17CpXa1N1OgspYqSvG/FVILWusM8GCJfdOAOWB4tnz3R3bxUIiafOqC4BRJiWiGrF/U
         KOo6m6Gq0KHX4nGXDod4vU5yqSnNvcJU2P3vmyYUVoRo6vhnC/10yaUPFRSwDwBynLGf
         RG0AgurDlTMij22Cp75aIZMLC5Pr3QeA72U/J/ZXRL9Uj+lgBd3nMm/2CmyEkS2nAtiu
         4ML8kcR9ZMMPOPOPXOwUL4fWL94CGpuMzxHGHLezXTqujgqWWxKMQtHzvUKCVaBE+cM5
         xrlA==
X-Forwarded-Encrypted: i=1; AL+hErHSSksRcSiGB4kD79pkyZl0bIl4SNE6SrJPoWUMliUSYSH0lutrGq1/ln6ZQZWVapzoxg32+RTXVtTycM6G@vger.kernel.org
X-Gm-Message-State: AB4q+uEDfPwOfpjm4f5ujisUitjbYci2Q6y4jiAWuXRrcS1aakfKV9AG
	YnT97+wHMkuXxxLzLjOkzmxhKz8QK49vVcHcCNy09gIfmI+ZBnKA1NTQXVdTQrH4gY0oIoqE5af
	xAd3spMszlfJOP7Dwj0PqbXfDXWOHNSBJ1QQoBra6zbpV++n1iVksIyOFqG+rQ7tdfBUo
X-Gm-Gg: AZFdTZeiwwquy8ULWs/G6GKr0yzxo/hLXNCh4B2FbHa9Or3JJMY4JtL7VrAOkFmkRdv
	7Yj2wAHfsHA/s4J337ZV05fJWnkUBn3NeSkk7iMB0lotuC9N7QBdeqXmkkiRgFrFpFH9ljU061i
	dnbTIkXthL1b3Q+4jpPdOBvXm0aqWcuMC1y02N8mp7yCNrlGzGxcQIeNGMJnger0beXGYBrwnLB
	+hKx6/evCLSbzhd7N42D+jDAeFjbCg/qSraBYl64CJ7Vo2hQPztHaR5d2XUhQIPPndYEr0ttSGw
	MWS8JLsCf+pVBZ1C16LsBM9HH/qBH3ga8CyLIaraUWOIg1NI3c1E9b8QO8yFzxxN6atvoUjW4TE
	HJ/qb8cLOiN1JqaZ9L0ioLsVzSwpKgl3Cw369gQE8uYz6I/JZq8ZNgDU6xYRjPEOIdihqnI5f
X-Received: by 2002:a17:90b:4c4e:b0:3b1:7329:a121 with SMTP id 98e67ed59e1d1-3b8e9fc1419mr4983856a91.12.1797259082634;
        Mon, 14 Dec 2026 06:38:02 -0800 (PST)
X-Received: by 2002:a17:90b:4c4e:b0:3b1:7329:a121 with SMTP id 98e67ed59e1d1-3b8e9fc1419mr4983832a91.12.1797259082129;
        Mon, 14 Dec 2026 06:38:02 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b61f468sm199630a91.11.2026.12.14.06.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:38:01 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Subject: [PATCH 0/3] drm/msm: Support for Kalambo GPU
Date: Mon, 14 Dec 2026 20:07:20 +0530
Message-Id: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACD/H2sC/y3MQQrDIBCF4avIrDugLizNVUoWYzJNh1ZN1YRAy
 N0rTZf/g/ftUDgLF+jUDplXKZJiC3NRMDwpTowytgarrTPWGHzRm4JPOM0Lsr7etGManfbQHnP
 mh2w/7d6fnfmzNLSeI3gqjEMKQWqnIm8V/7CG/ji+agmVl44AAAA=
X-Change-ID: 20261211-kalambo-gpu-e07906ead60b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259075; l=978;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=UeRf09QXgiGFnqR1T+kV7zV5rut2OItONEeWP8ISkMo=;
 b=CDta8yplym/lvOziqnNxh5R3oMVei8aRl8eYHAYkddFkOczplSlY28TnVAWzhwD+soH1axxCS
 vP2V00nMkBVAvEdUNsTX1RBhnczOR9Exn9vO7YGUsl4pmfvmXtMwjD1
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX1KkXHj4SaORj
 dF+oOAELGPpH3NmKGPmLSuMjKEfLpSwj+OW3ZwmaAftIhntpXCINySd4zIkpGELZuFxNnpC23lk
 4koEGn0OYpc2WyBfU5/179gMmBqHf2V31pudpQzbUpZtK7w78SvKW9jM160OrIJwDgKy0rD7myb
 jX3IieulBu4oebcvCbfN1tNw6skLMlrUMlflC5uvwp0tbNaUDSbfMdrILqQmU/yrB8/rN04oLjy
 NxVgIOEWeXLEcTvD7nxvgfJJS6aJazmn1WkTwyV5Qq7b/LnhXuS+LchUXmPAl3D5Y0HCLMrsOGr
 HLSl0aCV3pNCC7wqjRW82CWqaCplJ+vqmThDEaaEdEA1kfHwe+4a67N7R3roCoxI1ElfV8Tkj/5
 pabiXW3V0+6ig5/6dg7mh/1h9etk2Wt9lgR6JEq2Df0QC1h/QIziRElul+P3n82NjTW0N+swrCN
 e3Z2Hkn1ZGVvSmw9qcw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fff4b cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=QwylUFceow54kgWVFjgA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: ZmgcAPyIMV1hv9gd8Sjo_vtuwLTQ5i7U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX7MPIGNW9Ch4Y
 SxJKf7dPfLHB6WwAi+4ms+UTfc4LZKnV09NV2R5GXfosRs1Fq9VwblaK2ns4Kjj6CPcMsMH0jiX
 H1AgTjUMsM4RF7iMTBLnlXxskNVRv3A=
X-Proofpoint-GUID: ZmgcAPyIMV1hv9gd8Sjo_vtuwLTQ5i7U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058

Kalamabo GPU is same as Mahua's except for lower 2-slice count instead
of 3. Since the num-slices is detected at runtime, the only change
required here is to just extend the Mahua/X2-85 catalog entries with the
additional speedbin configurations.

There is a fix for Mahua BW and ACD configuration, which is applicable for 
Kalambo too, included in this series.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
Akhil P Oommen (1):
      arm64: dts: qcom: mahua: Fix GPU OPP table

Jie Zhang (2):
      drm/msm/adreno: a8xx: Extend GPU speedbin table of Mahua
      arm64: dts: qcom: mahua: Extend GPU SKUs

 arch/arm64/boot/dts/qcom/mahua.dtsi       | 147 ++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c |   5 +
 2 files changed, 152 insertions(+)
---
base-commit: 9ee9806cc2bca9def4bc3d5c2871330c2ef82f74
change-id: 20261211-kalambo-gpu-e07906ead60b

Best regards,
-- 
Akhil P Oommen <akhilpo@oss.qualcomm.com>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316468;
	b=3yGKIPQ7F1vR+3kqtcMHPodOMLDSj0fqeD4weBxxyR4ypyANmx7Deb32Z/u0OyPp3ixm
	 P68Pja+qexpoDsD4McHlWMUteiTYUFbtiZ0BgdXTqpc1QxGaf099QZdGKDay+jm1ktYP2
	 3HotavOB1D9tCXvD62nNQh2qfbwD6AEZKOYnpI6jiVcYovUIUYtfV3iNsEfN7/Juh1SWm
	 58MuLfZhXh5ugdom7Lp8rwS+mHXN1S+kqqLED2kwqDz2padZjX56MLKgRUt2JIDkuKI9t
	 74+A0Ph1jNK5z0LqFWRfH/VU0+ZfHP19Oos444IwIAkjnId9WBeYXGimKJqoarFF/dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xt5xx1THw2LxGLWRWr6Q3wD6b1Mlemh2zhMJTJ5ZXeo=;
	b=m8gQrvpq6rkgmEzyEBqQa55hKM2RAFi6q9nNKPqgm1Y4K40cLbu3Cetk16L7TcD556qU
	 Tx6wcap+UwT6Ptg7no0dtr2pEUdP2Sf/mYMAqaPeHTG0buSIvgp6epSd8z/Sm+r8HPFab
	 IBEi+Q9FHf6eE0srR7Df8Hb3bAKWmSZiY1V/hl2i5+teIKJkr1TMbPYevEdRbeYRaThA/
	 EbKaufZ3Lm24NrQaSBEB6Tgk6yp0RVD/as2PxwtIHjiEUXNVbmCJIy2tb+RPnSr+GCAww
	 om36o5Zjwdwhmd7bsBwE3NoMJ9X3j3x3g/AtIxrj/4jp1VGJZuG2QSuB8BkUSPYqF/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdZ96lly;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pljdbw9p;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A350606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A350606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdZ96lly;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pljdbw9p
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGuVm91427429
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:21:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xt5xx1THw2LxGLWRWr6Q3wD6b1Mlemh2zhMJTJ5ZXeo=; b=JdZ96llyoOJcgj5E
	gY2Lskshx7/JBrkBWMCqzR75g0Rk44hcWyIP/3Djam/8f77f7xiBzTHPtjztdK+u
	QoBFh4vfNFEzTCn2KlbtxBaYGwJ/AVD7wNIjLK+IMCaQ9p9/1kSwVI7Hi9b/ir8H
	3Tqsp+iAL9i+4Od1v/iv0zgJi2QNfjCeTkK3xkZHH8vQR6CqgvWIhO+5AChqECgb
	0/zJ837JKbBc4SbImqpYUUhYuluou13iedP/FTvJBTpxTei2Pmz2aU0rtoelXUCY
	A74SP+7bbTGjvuuHhJuOQihC87v4NHEEPCE8/StcWIdESyLPFC1dX8REjSJaEnuo
	cJl4XA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7h9a0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:21:06 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9545d18b186so186432385a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 12:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798316466; x=1798921266; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xt5xx1THw2LxGLWRWr6Q3wD6b1Mlemh2zhMJTJ5ZXeo=;
        b=Pljdbw9pwslOMhvzvQb440LwtBEJefN/pzgCUkefrdHvQpcKqI8I47C2aSJK+7jsWt
         7Y8+KGhpmeB2+pL8h/7B+pY4CIdGBSMM/7/qbqrsiQ4wcWh49zK8TAbhVgxzQ6KcSvTx
         hTj3Qg2uwu9RDCAju703LsyEPyAEzvyZ1UwJpHxm9r5QTIAob9aVT+Wu9P+31aynpNYs
         0wKhRALSrr07v60ak5d7PmMqA5cHlBlpIpHJ66zTZK4nFzpDzqz/c/3HPFy3qWPZu9zR
         SOrIEcfm1+aU4a78qoiSiR4e8HD2FB0CXq/wz3Z+UQgrKFh1/cjAdlVfEj3sy7Gy5GCc
         fLKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316466; x=1798921266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xt5xx1THw2LxGLWRWr6Q3wD6b1Mlemh2zhMJTJ5ZXeo=;
        b=pYF8MFPK0gSYLCQ303X9CHfTdMTXTR02UqK+rwx/HJDeL97G9zf7isr8t69ora6Oi7
         W+uc0UilUliq4k0fnEwjoFGfFmnyKykKL29wkQifjO+L7lHdKj3HNNHEnyExH6cRTVAh
         8UAcEta6XqyDFh3UWAQvKn/YmJ6ZFQrir4pxsJZQoW+wELNTuCJ+GkUMppix1gi8ZcSW
         7jSe4MQ8f6s2G1Pb0pD0p70PMCIv9idjOnimW5PTKqSne7Jl9Z1kNV2qF+WVZilo2Oc7
         kqYAekT3J85ZgtUUS+2xRSrbo1QmrWV+V0P5fUA4Ot8hbN4QVz9bMHvosErM9uFCUnDE
         ikSA==
X-Forwarded-Encrypted: i=1; AL+hErFAW3W5fXhi4tu6pxYKDHYanr+62AqUP0u+38YKLx5njyLl4RpDPV/B4aNmepaE1u4/RD3pwGXU08kAj1FR@vger.kernel.org
X-Gm-Message-State: AB4q+uEr431kMx5Tvo1qviwx5fC7J8oJQ5Gnwq1aecP5Oi8ctQ32Uhgp
	JQ2LO3X9PKbKheWfVsjYWoqOgc4fi+bY6/SsiZo+Am4qDOa/2HLegZZDtF9DSTst5immS5uive3
	z4qwFuxoHTalRiRUfV+M9jNIfeW9d2GG4wKNdXmwZrNJtoKhiAZrzKQgpBi0lq2fHVHt+
X-Gm-Gg: AZFdTZcqIxCcpquS1WEMQxsGahjQqxLcS51uvs5dP5v1xSaguT88wC/gnri08kdAEz6
	Du2WsGMGX6mAUSt2hKhmCg/ATHE48J6xNgaYoKR/fDyygPZgskEp3OEv/IaePqhTu2g3NmztJc4
	832LaNE4QObyoXPoJk0l0j6MEL/i2jFa73KdpUNKHA0leUDyOP8qNhv69RpZ+Fiuu2gh34t/otA
	AiIVVz9px4L7N1/i5qK7XZ8hoYrB9Ii/yomhqQ5RS8uB9NA0eu6P4XKhJuL4rkKZijf0g1WVSsR
	qOG6cC77HZCTFE/35PUGpjExCiZhl9JvpPjlHGTE3i3Krwzsg031txVgvA4PFtHKlpAi7kfZmKL
	v3FzM734k2uEN7ze+pnw25VYYPjyUSJ5i5D/88yRXNE3k7BcVj1RWXcDk/v4hJeZqEIcTynE1wz
	ZItk/ttN7m1pN0ZfXq1KgMNv8irMK6urzpPI4sFG1QqyDR/GpGDArLOT5X+xiB4MhWlOT9lmFB
X-Received: by 2002:a05:620a:460b:b0:955:7e23:ca14 with SMTP id af79cd13be357-9562ad9215fmr3154927385a.41.1798316465850;
        Sat, 26 Dec 2026 12:21:05 -0800 (PST)
X-Received: by 2002:a05:620a:460b:b0:955:7e23:ca14 with SMTP id af79cd13be357-9562ad9215fmr3154924885a.41.1798316465471;
        Sat, 26 Dec 2026 12:21:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea270e8sm4287792e87.82.2026.12.26.12.21.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:21:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 22:20:51 +0200
Subject: [PATCH 2/2] arm64: dts: qcom: sda660-inforce-ifc6560: enable the
 CDSP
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
Message-Id: <20261226-sdm660-cdsp-v1-2-c3d66a1e2ee6@oss.qualcomm.com>
References: <20261226-sdm660-cdsp-v1-0-c3d66a1e2ee6@oss.qualcomm.com>
In-Reply-To: <20261226-sdm660-cdsp-v1-0-c3d66a1e2ee6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Nickolay Goppen <setotau@mainlining.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=957;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oXc8rN+R0Ny3CIjUAsD+D5KRcs+HNKShlAZi86d6RYE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMCGkgnZgK6HvNla/0DWGbwMtcTWRUFJCgX4uq
 EexxTEDameJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazAhpAAKCRCLPIo+Aiko
 1UG6B/92aVt6kHvV8bRHp9FixQU923RzM43RgWl1SoLLIvOmQ0hYvXn2FaFcI9eJEYtr7bEDud/
 MbyDQResW7vUAjyzZobGhvfwcwbuZkcuaToHEpbpN2z0PJqncRk3l7bM6hGowKQ4KpiVGG9Uccn
 NI9aRL4qwd3XlSlFRnXC+d/DHQ1e7U5nIqzABv2l9OzIsPx45tl7AgIssq6+l8wSYJCAvALBf8a
 +us1Fpp3jRpv3fRlDXTzmEcEL8h1SWB6bt6Z4UQxz+60fcitItMTcbGH5fHuELZ8zO3kvzvGMFj
 ZYy5BbLi57sbKx2c8ezhDrpJtIM/++PGuuWcioyYfOW5dJ90
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: aeRgNE668nE1iecMwrpyGShxQztcitP5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA4MSBTYWx0ZWRfX+Y8Vw1abRTpc
 pgD/r5iu9zOIY0rqb3ofEhk4ye3R7eyofc7pz1KHBlO8BgfVgTy7/GX21laXgdg7u4KgXXdXoOh
 MfluFEWXR11Wk4bUV1yVigQk6LamFDLsHuxBt5HBifgzGI+FapN5olfH9rfUnRFUBVLFLFE7Spf
 B4tXqNb1rsC8ojmuIF8Pk1mCcH7V4zoLKqDUNRALSGdKpIRmudmN/hTuTaTxae4R5e1dGaz9oor
 fjrghZ543GHBu/4PqINkiCePnAwzaqe9Djbn7F93qsVTEQEQK/VZCqxm+IgnJ/EDA4P10UmJYym
 nmmQrXnVeb0kc36D+X02P+Q/POH0SnG6KiGAzqg6EsJcmPJbBD1K/S9cbMHsN6lDehKNNz5F/1p
 v/K/GDGpFQdiZOIP+BVupDbSaKu7XjkD7IYd87P+E4K1wDl4/KjpJ3irzhJ2iilSOsxEqgSvRVC
 KNHkyOKhuU8HovF2KfA==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b3021b2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=p8D_klUslefDql32VHsA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: aeRgNE668nE1iecMwrpyGShxQztcitP5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA4MSBTYWx0ZWRfX2ewB32zRixSo
 EsnpCX3stqJn4ry3CZONOqt+UbfxpwWNjR+lPYWDLuPc5LPvWgOdJG34o7z1X7f9Bil7snmUYvX
 Lzc72+9erpQKMlOfsZT+1TPTET+tdSA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260081

The IFC6560 has a CDSP, but its firmware isn't named, so the kernel
requests cdsp.mdt instead of the signed firmware of the board, and the
CDSP doesn't start.

Enable the CDSP with its firmware.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts b/arch/arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts
index b3e4a7c378b4..8f075d2db59e 100644
--- a/arch/arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts
+++ b/arch/arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts
@@ -313,6 +313,11 @@ &qusb2phy1 {
 	vdda-phy-dpdm-supply = <&vreg_l7b_3p125>;
 };
 
+&remoteproc_cdsp {
+	firmware-name = "qcom/sda660/cdsp.mbn";
+	status = "okay";
+};
+
 &remoteproc_mss {
 	firmware-name = "qcom/sda660/mba.mbn", "qcom/sda660/modem.mbn";
 	status = "okay";

-- 
2.47.3


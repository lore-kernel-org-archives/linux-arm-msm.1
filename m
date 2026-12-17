Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525226;
	b=rzg3b+IPW0j76RId/Zd7IgyQjRlx/1GlA+0b3ah28CisvJdWZH/+OFBbPrZp1FCzbUrC
	 XhE/n+Py7Xm+AsxnhkNENWqHBD3rVv93wj9mkZQr/WqYJwU2I623fx//rV78S2K4DouQm
	 WRzUznS2IjS1j9bdGryzng56agV5IiwJxnXJZA1e4wwqUohh6l/pYd8BAs7sqSv8UQQPQ
	 cqFc+X02yCQB0mqzz01E+tINKEgA9imzvtmidrTzeDVY47ESofUnlblrGhp8uO1+A6REc
	 bNCuHZ0PvT0Q1LRqyWnT47/XrdhPsghV9ETNaYVBqvGu/l+YTBC179WN4GvG1nNGgug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pSFhBVzvoU5+5LzW2WHSC8aljjUJ0Q5uAspCoZZkP6o=;
	b=sHRH37rERZJp6gkFJGXqR/yoDbDd0Z0FWKJ/IpkKby6EzTPe1hAoZbAwyik83Ut/R9pa
	 QGkj8uskkbW5Q1LekrX31BBuOi02H/j+/1Y6iEpwrkLKXPhTc8AICGxwjxBq/rydYooz4
	 Bj7srdbstSSjRBktGmu11VbeQNvZ0jMzzKU6iUvPbv/0JNiiJi0Io4NWn53Lne7RqRvDt
	 QFeS0FgQ8Vw956wWhWTW85kRfDjHrtHqRPMXHXhhx/E70ib+WMQZXKlDqqlson2iry2yF
	 HVAvAB/yA+7D20bln1aNN688vLXfnq59Y8zRJoV+UbmBtv9zLXUHoR6XoHz+hSRcvIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOIdKui9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zg7ck8T8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66109606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66109606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOIdKui9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zg7ck8T8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcbtq3860169
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:33:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pSFhBVzvoU5+5LzW2WHSC8aljjUJ0Q5uAspCoZZkP6o=; b=VOIdKui9vDmZ1kbJ
	xhOaedu8Fa6b8cTF1I6j86AkMCqno7hUO9xGro6szfo8k1vfSLgxVxUouzpALe84
	mNeqU8xsZjEaFFh7HD8s+3ZaPmuhMP/N98MxBO9SgweMQA2/YKLr+1bVei7UYhMx
	2aL9925BTo3bFqhPehusYKkvQtcscEez8bn55pvScbHV4+fcFr2pVUlR0Tkh85FB
	7QddhU8zQjqlOZw0LSC0NCJjjzib9QF/e6h0NGGsJ5jcW3CdWTF7KFXZsQ/PMGH6
	gywnuCwy3P+oY/6YwuqNQVkClGvTotKR3F/vgaNm3Qr4Y298u8DI/sPUag4gWFMs
	O/kEkg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yj6pa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:33:45 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso918631a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525225; x=1798130025; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSFhBVzvoU5+5LzW2WHSC8aljjUJ0Q5uAspCoZZkP6o=;
        b=Zg7ck8T8peWDyEFxCm+kM5gczFDgV0SiNFICTUTueblzFcJEUptRFGECZNxoH8SKpu
         j5xFWI+HotouUuhBgEEV2r6EqvgY1zzYO6ez9xWHDDjAXGsl8iy4ODtHt+NNDl3L8wia
         Af5fmRD3xByTPFRDQYeU6xzSLXtZs0tbRrzkDT4fy5kXeoKR7If31WnaE1bnPqBis1mN
         Nw6k9dbezHukueJVP+V0qMP/wRZ4eJ7a5xyfhyl1ZS6FGk9q77Ck9UVDynS2F0GiDJIm
         oAAVS195nmlIyWtVzrMpNhsg9CT/3cB5p4+ug3NxkWvISGk1T5LjZ6FAVx+oOhHEhgfq
         rsIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525225; x=1798130025;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pSFhBVzvoU5+5LzW2WHSC8aljjUJ0Q5uAspCoZZkP6o=;
        b=QIPTvmA1d3wyBw+D90MPtgqhzOjD4xlhvnP0Whl6uATsN86ORqBxRV01X91sDhEShx
         8Gral5/lOkYjO0MiqVCCdcd4/cOSKCQ0zq23ftbiQGblbrAhF1qnutGPfw4bEc1wm9TR
         svn5gCbsfU/2+BzpV2JKWoP1x8295KaYMxb4kRQ7f+OxEKSQ3rB8ZFxE59xsv3uI23Ph
         T1hw1nrFHtzo6lVmwqbLhN5ixEX4/eNF+OHpjOwZ5LJudSKnWQmrYzFh0GZLbO9L7+mA
         R0oda9O9AdSU3Cz1tFgllrEz42QzMds4IK5kTh5gtCp5XCxJBSMNdtPDCU8xYRSORD4N
         12tg==
X-Forwarded-Encrypted: i=1; AL+hErGZSoEb0kNIu4km1SnhCXkvAQUXYOSfiroF44vrN+BDDaQSP/FN5C8UMlBNVE33fEgD0xUpxQgG1O4meWaB@vger.kernel.org
X-Gm-Message-State: AB4q+uELt7aAWPgNHO8YvbkqXszcuGqWX39RbjdA9MgUlg/gRwFwaqZ2
	K82oodenYh9/PVfK5sUFydPvDNAnEzlxLZO8zafwIUrqopcyLPINLmDA1sWcM8vURkc7L3g+ruz
	rxYOYDeUBcPrEoJLsLKN3aOuVxPl+sIwX1Qk4HViOHIAOehNGx88Bli5JPlR70ci6WmcOVtouH3
	Id
X-Gm-Gg: AZFdTZehRoBjG5BfvVbFhFlWzPKIuPoMZazwOZ7FefI93+3vlGE+qyD1R+PPVuf0GGo
	fHsyslyewaueDHu2rzXBTJRxJj/pfOOItNmuEurMaZiOE9RPro0vw+bFKkdUt81zqrRmIfurdIx
	yT1ng0olggKOw03U3DUME7EtKE3+VDRHS2wwZuOm1n1ba0ahjh3ulPU3P6JCi/qbdniC1qrUEUz
	qcmwTU4MEvlr8zqBF7kY4EueZBDO9hVvNj2UFG2Q/IPf/8b+0u9+4T9iHwlLEhhPcEbBBPfjjuH
	PKkl6jzFPHloMAvGw9ZjnqVnYor1P+pjcLavj1cLlms4SG4w0qIdWpD5jLEQ/9MR4mG3blQyBHw
	gafPXv2Hhknfza7w8xRG+mHEe2anEGapewDeWr89Jcf01ML1o5ybZYr7cuxqGODOABsJBqXe1ny
	9DithIOrtxcQDrArc1uYpi
X-Received: by 2002:a17:90b:3d8a:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9701a4dc7mr1814531a91.46.1797525224897;
        Thu, 17 Dec 2026 08:33:44 -0800 (PST)
X-Received: by 2002:a17:90b:3d8a:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9701a4dc7mr1814510a91.46.1797525224375;
        Thu, 17 Dec 2026 08:33:44 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm8976692b3a.29.2026.12.17.08.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:33:43 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 22:02:56 +0530
Subject: [PATCH v6 5/5] arm64: defconfig: Enable Qualcomm QAIF driver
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
Message-Id: <20261217-shikra_audio_dts-v6-5-d316a60a2e4e@oss.qualcomm.com>
References: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
In-Reply-To: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797525201; l=731;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=HHDEheIKK1ZOUsOvI3R7ftYH9jNDwC/afl0yLI5vmsw=;
 b=D6jn1PNaqYSdFGJw/baNL5qZiwTTiTX0frL/LaDZ/0etGCypA3b3IeCgtLbDwzzzDzuQOkeQE
 /ynXY7uETcVDyHadZoUtirg2GoxCol7zbbz6n7wkWVMSt0+1TIEjZ8m
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b240ee9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Y3po26Zntl-QirP-WZ4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX5e/Fbg3D7jes
 EhZGGareS3rnRXn49nOv5TZHCTOa9tMiqbhqoyV0hlkgnNrEAC/r4ajX9mPUxqKyZCseNjcdQjY
 NmZ+4jCTAulCJlpfsC2idf93mpQHHvs=
X-Proofpoint-ORIG-GUID: QlXuFc1vdvL6WoR7yLv6i3RVbfNl6-ad
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXycK+G8Zhz/FX
 c4y2oxW+z4UEAGcwe7W7c4rbRxcbcFSlQTYjltOo32YcNy4uJb6HZrZJDT/aGzWc+cujN5IrtW6
 8pElpBubMKt4uw3/M0gtApBE0gk6MPNmVlDyGQYiHFu/AmeWRd54skNYO66sGN1Z/7Cxem/RNoC
 qTtyzjcnGo5LVIeYM+sr2rWRsMImYiXQstciLZqduFj8xCKH+WP0MAuWy+V6xnvhfRWNNhsSpod
 t1H8QqV7KG6IBPWA6Q7zR7TYKaHEoSdc1FfPqtoIjB8JBlDakovVR9ElzFnCF87Dup2QbxPyqpV
 qZz1jAgBAbEVeq0TgMlG2nhoFnVBnri7sSwzcmeJPF2U95KpWuxS9YtkchFqVtgamBHwSotin0B
 IOam156JWQVnDE/fXybLGYHuBp5yjq4miM644wLdQLz8rafM5LIYBUMag9c3/iEvrsMy8X9xQcZ
 tLpEWj6Uo+E/QBJ4vOQ==
X-Proofpoint-GUID: QlXuFc1vdvL6WoR7yLv6i3RVbfNl6-ad
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170065

Qualcomm Shikra CQM EVK boards use the QAIF driver for Audio
usecase. Enable driver as modules in arm64_defconfig.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..f440d42815e3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1131,6 +1131,7 @@ CONFIG_SND_MESON_AXG_SOUND_CARD=m
 CONFIG_SND_MESON_GX_SOUND_CARD=m
 CONFIG_SND_SOC_QCOM=m
 CONFIG_SND_SOC_APQ8016_SBC=m
+CONFIG_SND_SOC_QCOM_QAIF=m
 CONFIG_SND_SOC_QDSP6_USB=m
 CONFIG_SND_SOC_MSM8996=m
 CONFIG_SND_SOC_SDM845=m

-- 
2.34.1


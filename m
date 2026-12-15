Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336578;
	b=GF6xzgk2tzjQtLSglKRfR+yrs9Bivuldn/6Z5sz5cTAJoFLrNfOZXwHlc6NhyoQtx5BD
	 cwetDLS2lRJ0Pcd7y0STy3grYa33usGx1wO1dYa7LRVfHPnQFtGTvNhX0pp1YEVnVR4pT
	 WHFim0FKs6rMn+7reUxrHGHvvzMKRQbiml2/ykEJhIrU/mJM87ZJ9+WizqaPPnQkC0VLV
	 TCkziuerG3I+8d2aJLhIvfpR7B9yONBj1IRfPuFcFX0MvDLVft4oUgOeNgSMbboUs+vYi
	 eggXJe3faoZBVnJDg9iW5ibPbuSlwesTpqeSwR9UnpEQ1VdTKuRo0iWA828tJpoCcNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3ykwK9luOOTMVlt8V1iVAC3ZdOIULIsG2YsHt6pnnl0=;
	b=4jT4+GvCQ6sSaEBRz7gLGc2+PfMGYgnI2Uf++IZaOYmn9NTxJWytTrc/UOZuTXhVtKUg
	 Bmd6OovcfdSZryrp0qZlf9rzSMd4q/kxIiwbbB2NH4qWtwYfsxA6BVqWQYUB4bKC3bM5I
	 hMXJ6nWK0HcWtQUhgA6MWrPwtttYlDizJ+CbdgR5+iMeibc0KyUUDUSb1+GlTLIPyYw+p
	 MKMDKZYCK1VZWoFuVgi//hR2U77noFpS80o7aNOVgg+D3DOc4v/eP8rbhsxDhy0DPVFZ6
	 Jfymn+A4kErNViYgvHr1QrLxZXZF59Aqd4dwSb7pVHHvr/EbDPhET5AlpnZp1/fhjJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTcaRkgP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W3nyxgI5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1B8606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE1B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTcaRkgP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W3nyxgI5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Kw9B2763009
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3ykwK9luOOTMVlt8V1iVAC3ZdOIULIsG2YsHt6pnnl0=; b=YTcaRkgPCdPusnA9
	6cu1u64ABeUlIKqxc060EYoXVQ/371hg6zDcQEQDGY8YbSZBT3KCjx4vsc2Dahke
	2i0WD2VpLTnKO1mWuUdYwAiRZLhNzRHS1I5QQyeuQfbTlZ2mxqsNrwzkXwH2jEQq
	Gnunl9tF/34lpqHwvjy5aJL3PSL4AHD5Ih0qp4/x1Ut34s95zNUiwjCinRBHVmI9
	5Jscue8FeZWF1vswqq4k6zSF4nrMnTpIx6O1sRlGono82CMUVxbaoABvSQpUlMMC
	YNzSbnQIu91Y5dbmD+WVr1ttkStIDR2HcgoKfBoBic1H41ydPzfrYfSY6IVnHt2e
	3zgoFA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sb9ct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:36 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e119cacab1so636971b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336576; x=1797941376; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ykwK9luOOTMVlt8V1iVAC3ZdOIULIsG2YsHt6pnnl0=;
        b=W3nyxgI5LvSw7hz1YS25bzarEu+5QJZzVWzNgUnD5noYOYjaEPVeLJVYhsD9AIw4JE
         Joey94Q7Hw97MtCqKIWKiktePUzpxwHwQsu/rC7oaJKCfhVLUvL0r8Tq6SKzJIUXb216
         MohUzbbkRfY37+I5w4op6VqhVegtQs5llM4KcybjM+abmcuSBq9joHPPwnGyo1hVXHVf
         0Cm0I/iPDEXQZtP7VGLR3Ba+IvItQ1FNwxuTKBSV7zJp7PMOkRzX+GPHVVEq1Ba/a4VS
         J0edDWO0EgbJ8FS5weWNn6HjxJ9L1/pKwhlyQ/L6tjlzmb4wrGJU6zQV2NdiUbRssWj3
         zoWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336576; x=1797941376;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ykwK9luOOTMVlt8V1iVAC3ZdOIULIsG2YsHt6pnnl0=;
        b=Sh3Li5oGYWXismwiNkFWV562P1sc3Md2fynPM5CQQDEDZYDM1KGEG755Qy+pZX/TC/
         qE0x4CCwtp1Vs/FsCKIqZ8YIjPNczrizby0l6j6WUhmXiyiqlJfb24RBq+Rx6k2X7kLq
         36az785a4HhjOnHYXvJunrejrRs+t6XaVLw6j52Qy+dxcLQL61RyJtu3CgqXqMr+lz4n
         Vu9KBEh5XVJv7PXlJj4iQTtlSUqvp9RPhKOqynFthWEt1+HQxNa0efUnD6qEsfgpXHqo
         OtkkUQVKCYFzfJ4BvNhVIkqcOUNq4fpt1tzS/3EjiuwsqQxrVrscq1Hjm6Op5nJU6HnY
         YuIQ==
X-Gm-Message-State: AB4q+uE4o+O/sTfn81NkhVIl86BhIvpiDcPlm6k6/J/eiYYQiMsM3T+m
	h9VuQMaFLhMK934+o4K1HwhPjCgg7h5tTnGQ2dKqF5trcpNW+ZOLnnn76TmtvM6hZbu61xTlG75
	9O4Ize+AoIrPZg1SGyjmNwGwiSxb0nv4BzyFRAdfWVvtxs4QixGS14jxG/rXAuDjsfQs+
X-Gm-Gg: AZFdTZetBInta4bIysAc6NbCR0vN7JqWw0SqpoDsEnvK6riofFApRl9bcVT52/8bSmZ
	FqjNuIdCjRT25zLdO6c0IQkJJz6xC/dvpSsoKwlJ7zlyd45UNeCkbHTgDCNZ60tIjZh/0ICNjvc
	28fgT8QhaGJmHin5CRfahAyMW+HTR4jxKTO/V4HBl+ruYe1s9h0wG1f2aFTNyvUWyLAW2+wXZyJ
	EjSeusiAv2G10YRTd9iWntNRE8X39nX/Tm5HvYXjZZH8dFB5OqCK5LzVo2rY8w3dd/O2UlkxPre
	LLyDQVFvlHkgLi4OUpErzpMM1HaFe3iYEzEfm1qHR7ttYY2U57biCc+7YOp3gv83XGcQ0b5o+v7
	0ubQtyUhC5mR0iNrWyEruWqnkKBZFGxsmOu9JOLmeIfaYCHG+BS7nzGrayak0DSmGA+tzj1oLfJ
	FxfUs=
X-Received: by 2002:a17:90b:5544:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b8e9ff41admr7574205a91.50.1797336575817;
        Tue, 15 Dec 2026 04:09:35 -0800 (PST)
X-Received: by 2002:a17:90b:5544:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b8e9ff41admr7574162a91.50.1797336575303;
        Tue, 15 Dec 2026 04:09:35 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:34 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:54 +0530
Subject: [PATCH 7/9] arm64: dts: qcom: maili: Add camera MCLK pinctrl for
 Maili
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-7-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=1780;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=OOFJItyL1+cnNKh8PyKoGoTasFdrTtO5RmahruzdJM0=;
 b=9JZp88ftuZngefNgP1U2uBdmVnzPbMv3zPl9ceb/5MBsYQA2dZUXh85rsY8DEMDaEF/fIB5d/
 czoJdsAHfBZCPN6h/+V7/3eNiLqhlDomS64ZwWn5bUB/4aoIWG2bKRj
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX722APu+8Cak4
 7NKk57u7IL1MgPiUs9JKllZf8ZINVD5PFMPZb2Tgwqi4MtovhQrapDx952o3NZFIXnHVR6R5DXO
 Cwp3v5rbNQNgnTD7Wgg3g/In/7I9zNc=
X-Proofpoint-GUID: 9A6Mrft-hUcb5O2K5B-YKVvF-ubcOQbo
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b212e00 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=IHoe2CqtIN6RXqwRSgsA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: 9A6Mrft-hUcb5O2K5B-YKVvF-ubcOQbo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXx8khTg8qIfyY
 r0lRXVGGZe+uiybkbI3e8PiZ1ouLheliBAHQB7UqBS2AoaOMOtXfOzO9Nuc5PXp70XXK0sl379R
 a9QPTdmhKdYEy70Z4Vg//ba1BNin6lQRYUmtoo/DhGMcanoN98KMcCyemYlfkg1iU+fFP8VN+7P
 I2V9sCbaZUbk0KqtVqO0yMk+PgfJ7i+GRNOwRQC4m7HGfX4MAcN71cE/eGFwp+KRkag4JE1PdAH
 7ofPhy0Xmk5lquHsSxuGdthNzfpTrFqwJfRSsqSUWweQGfcLnCiWf89NEic96gziAhtjp8wExy4
 ExF6sE/muozRyd6yUzuRDFwJYj1x74U7/cgDEbl545f7e5S1xAs8nm94NR4AwzWpvWiW1y3DkOB
 tnq5vLeFqQzlyOl6hW9NQmEWxiWmadx9bnOCuxClSkBeQXomht1r31eY9sEFt/A7Wi4jEy0TgLO
 MFlt1n+3OS/YTjmAr1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

Define pinctrl definitions to enable camera master clocks on Maili.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 43 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index e8c2871fc2a4b34ee1bb000d5f8f6d683b9b3568..9d504e089ea503e22a93570cba0ef7cd187c4992 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -5487,6 +5487,48 @@ clkreq-n-pins {
 				};
 			};
 
+			mclk0_default: mclk0-default-state {
+				pins = "gpio95";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			mclk1_default: mclk1-default-state {
+				pins = "gpio90";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			mclk2_default: mclk2-default-state {
+				pins = "gpio91";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			mclk3_default: mclk3-default-state {
+				pins = "gpio92";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			mclk4_default: mclk4-default-state {
+				pins = "gpio93";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			mclk5_default: mclk5-default-state {
+				pins = "gpio94";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
 			qup_uart22_rx: qup-uart22-rx-state {
 				pins = "gpio98";
 				function = "qup4_se3_l3";
@@ -5680,7 +5722,6 @@ qup_spi0_cs: qup-spi0-cs-state {
 				drive-strength = <6>;
 				bias-disable;
 			};
-
 		};
 
 		sram@14680000 {

-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649590;
	b=WILLMxCHRuTPVB/E8pd/oVMrwL9tEJt1uH6dNH9pwii1n0pkXQjtYhVATRxh+Ecvl2oC
	 wn1Sm3sEZQtyE6e4YSCKFBR84FXlhTjvNNcsD6MLulI0uwMps6ElX4Lj+irwN1AWY6QXs
	 k1TCVFRnSSwKKXom5B1MCsBhCadyVAOzn1c8LpcnBNfFlAQ0wHSTSYkPk8ceqROa34PB5
	 cd2+LKhHvbAS+wS2AUoRbZWoW5ky1zr0RDe6TzvUo/GHFGnhVh7IxK848wYx4FkIc8Tk5
	 IKynxnu7uyeibj/IjDgUk1nyQ85xhqZcg2dVhjz7hcVeGYYwV+pAUXYSWOwJIs5B4Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iYf1Q47d2cFwGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=;
	b=Fd88ohWVSaRC1wXBmdf9pK4+hMJcjgU4CGUHrpDBwyjgv7Tu9yROwKQkP7NjGYYTCyfR
	 Z9n+Oceyc371HHcFSvyXxXdihuynePSpE7BT1drrnVOxM959s3getHbg1y7XmeV6mO6cX
	 rhAg8ckUdLJvzvxib5AcMVB9TwBN1H63SNYa4KfJTUp7ICoeF6u5qbin99niGMf/j4gCM
	 ip4ySbxnrBIAjPu2VFJ/ghpSWFpr84LX2TrXG7aPr8wOeOxSD2ToqDo3qp7Ewa7K1Gn4U
	 PX/CxXvqvrPRPOr7ZGucBAsHBZjep64R9udLqh4TigggI3wlY/4zKP/4tQ1yXHjNtjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDK1enj0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpWpxuXv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B817606A68A
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B817606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDK1enj0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpWpxuXv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqFaE2832130
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=iYf1Q47d2cF
	wGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=; b=bDK1enj0d3ztLWQhxz4Abs/tDGT
	dIRYa2HD1raInUfri5/l63Tw6h82pBckjmdCDuqxee7Gx1qK4XtuxqHDpWcVECLX
	CzBEAAI7InPbNDNHT22OAYzE/RTqxx1We/bUoiU9T5KteDpHB2FrivjGPpI9YRQF
	rwvoIBxdyoGKbr8z6Q98bSE/sJXTJx/dN8rYhYJA5Jx0owYxwYFpGC7W1wASWUCH
	mRmA6BqSiZrqA4VLivht1iRCkVEByM7zmAq149iY6hyWHNGenKlkXENoCIOzNZAX
	NwNdx/rIY3WnowGOaLb1h0mqtCDuFNrtEwJwaH6nQmnbTOSDd+zYuCWbVPA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa42aj5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:09 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso5839605b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649588; x=1799254388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iYf1Q47d2cFwGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=;
        b=WpWpxuXvv40EBazUrk5oikdeQqhBEfec1Zqox4heZC8buMSYnG8BmdFLuVxXeMuT0R
         VqQjWVoHZOU3q54/B1pCrroZylW5BDJshG471XmBe5VvYVtJbT0HQli36WOBYJ2yPlJm
         0BaZGXyn+mbIOWj8B63Yd1wtZ0/bJm8bDgS5PSgG4k5teaPoACz8RG/LCEAYCOZseCEw
         y2OrKlezeEK5bOidV8kveHMjU37D5DXKRws04izVAIjrgtywcHM3ybmePJecbV96pSNe
         bU1L4YmAPtlsQGTnClINPSqOLBcKCh3wk3TfPsx994bGiKlcamzHoBf6KDTji6es2vNB
         Pv/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649588; x=1799254388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iYf1Q47d2cFwGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=;
        b=ADOVlwtl01CUCzH1t2/yMFPxm1XjVQVw5I/snYOT2fw1EJq8xYZivAF1hzmHds+Umk
         nMdZkJ6NCuNTuKqNH0eHSFKVkUhIckEAS/DwX4XDbPWjPo7Um8kCJ5d9Y3hE5/kAy3yU
         Fq1TJts2MK9tHQpeN7MzLW3S4bPF9yrNiMvU2Sjn/pdHyen5WcJMqWDfKqb43r3kE0Cw
         QvSObWovZCpJ5c6yDi6Muz9iDIZIusnu83fr9ZDiVGtJ+LfvW21o52L7uutwfgXz2NoH
         sezUPkmWDkhg3rKOOCxoFP4UKKBe2qJma6U3cTgVQHg9qYzNBvMZgCWPBLuxVAMO0qld
         HYDg==
X-Forwarded-Encrypted: i=1; AL+hErGMlFOAu65furgj/jKMTFLHxaV9Bfqf1lkYnPSbgwTTkRxbqZw2/O2eehbrMe8stPO3VB/TvOR47IVkc0gV@vger.kernel.org
X-Gm-Message-State: AB4q+uFkYt1ornwNd0tPFJkU6qQdJPH66g3dbUTEI/lyj4v8HB0DZPsc
	oQXkdwNMkEpCjVWzkG068cHxaFKZ8644aVAwovlyUhQg/AmCpN+Ex+lMFmwhSgI7C2a5UQ3K6PJ
	fXf7TkT98V1uzlAiMll5dUKdJrHHOK5nic0X2NvPo14IJ9K7/HZe+h/WGnMmYdNygc15W
X-Gm-Gg: AZFdTZc9beQ6PK0udmdsNDE400yJHNuRR35vY6S8vSFJ3sC4cG7Uou04xCjhrj+66LC
	0aplswPSOnaS2oJR1jStQQmuwv8ha+sF4gd9WZJJJKN97/dIqrFcgsv0WyyHicvU7582cUd5H0T
	OIoDG4cgWRzjmrlr3hQLwZou9GtWyySn67g3SP2HvrexarCZtluTqI6sPzDrnbzdj4tvMoxaKzJ
	8dxKy+MxWaEbo8EnG6pwaSoB8vNu+BKKG1t9sN1sm8WaB8QXxx6A2pSccGxEKLlVj7Z6cw/31IL
	js/UkAMF0w0V5bjieAQN07B8fcLr24QN/egozEOStzukrTnmvuLD8a3nH7K80X+mUcEPZD1Kez0
	GAUzleffWWzJ55v8MMtV/Vv+ByCnTgIH3RFN0PvgAlFI9OFsmwjJh7pptLxF5wakTWs20ClJTDX
	IcVmhakiW534yc4aHgosbgOah2aWpyAdaoith/wIW9lHMje4Np7f4nTUZCZkTsvUClw/CQ7yuV1
	ts=
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr21606231b3a.34.1798649588186;
        Wed, 30 Dec 2026 08:53:08 -0800 (PST)
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr21606219b3a.34.1798649587754;
        Wed, 30 Dec 2026 08:53:07 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:07 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 4/8] arm64: dts: qcom: lemans: Extend TCSR register range
Date: Wed, 30 Dec 2026 22:22:35 +0530
Message-Id: <20261230165239.3626774-5-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX6F2/61Ee/R5b
 Rnx+Qkdx/L4MbxETRTfPLgt4FqGAp4MBA00huQFNvYThzm2A1Qbu7cYwItnscxYY4kvEN4KDL7E
 VrzXB3H4gRlE3ulic5sYP5vj9nMbx2EY+FGxElUJxeMBNEr4/fu9IXzhvV1Z7SVS/g60KhTUHUe
 OfGp18EQjtW6T3iE4U/fQ0BF7rb0vvmSOEsY7lx1rVOohLWzfSy1Ojak5lSK06ZZcJtbAJT7Log
 tC/2TQr5lqVpHS9mjpydJmuJWZ1Ufo9gRHAKIWcrDcV511tvY7R6V5QsQEDfYH6NpwjbPsjZP3i
 lS7IeGTQVTIRGgZWkR9yEPG1ivasJOOxMnFf8l8c0zT3/9rXoKgNdzUryDvotRcu2EJ6PNAWm1j
 N+nJQrlmPbW6/TJJd1HwTel411Te3IGH3Vdu0Mz6/oiU0INd7Uz8d44eF1fGB4F49oX0EC6GlQs
 LiCdjurS1vSRh4C9SoQ==
X-Proofpoint-ORIG-GUID: AmpUOMARd9qELd_rQZ5ulMUbIr_RaM65
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b3536f5 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=yMJL7SNBTKvOXhvp9UwA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX8d+qutEX1PhL
 AamauKeICqhl9iiep2oT5rlRQy19sYGD8972wfc29w51DjCUAFa4r5+h+xBEEO4IKfM019669jR
 3vHzoxArGBCe0fFogvf1Mx7IR522epU=
X-Proofpoint-GUID: AmpUOMARd9qELd_rQZ5ulMUbIr_RaM65
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The TCSR hardware on lemans includes request and response
registers used for milestone communication between the HLOS
and other subsystems.

Extend the existing TCSR syscon register range from 0x30000
to 0x40000 bytes to cover these additional registers.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 88db1863e306..7d915023814f 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3106,7 +3106,7 @@ tcsr_mutex: hwlock@1f40000 {
 
 		tcsr: syscon@1fc0000 {
 			compatible = "qcom,sa8775p-tcsr", "syscon";
-			reg = <0x0 0x1fc0000 0x0 0x30000>;
+			reg = <0x0 0x1fc0000 0x0 0x40000>;
 		};
 
 		gpu: gpu@3d00000 {
-- 
2.34.1


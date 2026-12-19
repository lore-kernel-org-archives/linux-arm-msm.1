Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678796;
	b=rpxnwrLzTBnKFbUoYTeTQ8R46kMl9IHsKvywNtSaNmISRaZqpRbCAesCfUFQH8BRpd4E
	 9fS9DfpVwoAGWcB0hFdLqjqw7WaNnFYG61kBupDI5w1vuPwkZSWB+wv1sCbGwH0A58Bbt
	 OrkjQ2soXsVPTwOfbabe7qWOQ2QK7GVpAcrj5XHgK7G7+NEP/c4jNwDCav6wprj88DlHw
	 GNo9HEMCYk5tkXq66PtFjX32QM6EVEbqn5iLYT7yeZnmrsZHYca97tATreIupJu56NYo1
	 +fJ8OaMH891bi6OMulAb8Og/3LfZ9tTNxgpqsGo96eMyio46E4OevKL2vn/ovSnOFrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
	b=l/e9M3FXouZq7bOQlw5zQ2BxteZH8oz8/H9ylaD7+x21Zd9cDVtmDa/8EV+8+QO/Vk9r
	 EEA7zV68iojDZL99Zpzsn6XYF7+/ldc3SlFpR9e74ARgIg3G8+ylreIjr4yRzVJSbKAX/
	 AVYh11cAF8n9ID367SNXs2xCF2NPqG8AF6UnsNF7wTZPDZPafPqMOcREMptEKBTE890tc
	 6n96WKbwcQdm6t6av0PgLlotZbIf3o8xrnX44bqJXSHH+uQp8KJR9djh+xmYXD5i1Bs1X
	 sT3/wpuRofiXc4m3D8Mgjl+LdfuBQ8YlZJkMXVKviSaZaPg2RVXfesVkBQUBiAXUpdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YVM3Ely0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmW+1tZC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B35A606A339
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B35A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YVM3Ely0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmW+1tZC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ9tiNX3097504
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=; b=YVM3Ely0eyWpt+kJ
	U7Fhl+VVq4V6Ea9TduVd6zQGAPazvTzBKxreNQFD+Y4kPFHRhOBi0yk7co3wz4DY
	MyKzh25tr17wmU7aOOQndZl4lasZ99fB0vjA4Jw7Ze1YHjpwd6rqFWm6HMAYqmjg
	zFG7Z0LA7xhbIgBfydxq53DAdN0ZfUzpp0QyZB6YdChxJtm+l7Y2Rxh7QY7IGju0
	883P00zbQyFHLfO3FRSC0/57ZlqMjai5FYN4TSqHjfuB61bZjtkIIiSnB8vEtssN
	qs32Hfg3sUUoF5Vq9WqF3vgGGhPhdL/WWr5tNmami/M2H4S2JlmPeAyFm89a7w+o
	xXaRLw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8nnb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2005ce21so532447685a.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678794; x=1798283594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=hmW+1tZC56YOO2K2Fvy/f9k1vD4w0pQzDNtmlEe1pBTGDSv8vwRXTp9CN9DCWUbwID
         uHNsgp3ABAkUTolKXFkLDp9DiDzTOHXYNjW4+QV/ism+pWzRE412ybyQpCKlmcCUP8nl
         zE0mb2ieaBPSkzbiwIOAF48sTtKdzwVOjFxfsKvZJLR0ZSpLzjF5K5r27M8WPVrlcFzK
         G/Fp3r4OO9YbdTDL16ET1i+cBy7Xr4eSdIBtMhxiZZqogLUsLA2Z38T9UUGVSTcibHJ5
         sczf1Qf8AmTUF9g0wgfuARj7H+AqK+A5l8hUBsDi/Rnk5NwW3u7D4nwqGcfnkcj98qWq
         WxjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678794; x=1798283594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=R/rIWthYDLVQ04An2m+FBted7cAVmdlI3JEfeoLdN06f8ouEgBz1FHemaQFylSC9u4
         dy2Pjbzfixp5MJlKwR9EeIkXMyvR/wpPHLSECowiTQqyUmDHWyzxOmNV3gO3TR038yzp
         DsIdILi30JaEdz8r+Ft/okdQeI5GRi1z47moPuFMdfoPUrrWGP9WwUvmQJkWRXswC5Md
         NModuTORclFC9hO0dQKHuIRAnIgUpChC8l848DMcZTN6fL/d07kCCx0kEQnQiMnacZlo
         K3uDE1u6h5b2nREbuq7KqzmLJw5DQ37tzKlN2QK+Fe2rbCc/CT3J71nPMKghuCLDIldb
         4rdQ==
X-Gm-Message-State: AB4q+uGjLlxhiYQ43EhCUAXyN1T6dqaNlOpFwJDHImV4mYQR+nlWNieH
	mjtz6XgHOzumz+lTjvCCUeBz9s04FZaDcmV31RUoM4t4g5TuHTHLcOhq5Xn4aVgeja13Y2L3mr4
	NpOgObTmPoSCTqdRyUzP6F3Atx98j7ereH+LgsgGUCZSwhBms2Q8YoZoOEAW9kV2GHoA6
X-Gm-Gg: AZFdTZfBks8FysKURCq0ZVd/ibV31G5XBRCp9MSFrADSbhVqAleVd0XBhv29uGXUxTT
	vpFn8ujejuq9Rld1FFK2l/2JGTa8RcK6ivttcX7bhdVJ3GzmOwv9www177QrSPACKdotKsm+Wj1
	sMm2sX0ncPO4M1IegCc0pzkty4mbUZ9fWQEZgpyfOxeCCX/PoJJdAfmaFPaZIVGPy8qCqcUP21V
	H4yTwe9j9OU9TrDD2wRmFA/vxcZTURgZghdomLN7TMdtU546dqTGCpKxcuQy1X89lmPobjUyMml
	1g8YgkAwFp2xbPIDIMcfAANNBxOYkYi2XOpC3FXDGkZcEgUG2+b/ROCzOrmwhLLaH6a2j+MAW9E
	ICYah5zrwoyPU98EqPbNrv3hj38UanvOqRG6HDAwvevh59fb7y0xNXOUWDfecjOjrrYsArjAnvo
	t9BuGXRJb+B9OHFLCZA6drx2eABlstIu00GSxPPW3xt1WuVO/Wvrbpy6j9jwGya7cSJlr1VTo2
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id af79cd13be357-951da0ba350mr229417185a.11.1797678794021;
        Sat, 19 Dec 2026 03:13:14 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id af79cd13be357-951da0ba350mr229412385a.11.1797678793466;
        Sat, 19 Dec 2026 03:13:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:10 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:59 +0200
Subject: [PATCH v4 3/6] arm64: dts: qcom: pm8150l: add LCDB regulators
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
Message-Id: <20261219-sm8150-display-card-v4-3-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vFZdnIVDELGQorrLXqxIgOkdgfdot0pm1EFYHmCBaeo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma6gW5NBu1KMH4Ck2im4QexwzC77D/OLMzoj
 GkNfUxYP/eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmugAKCRCLPIo+Aiko
 1bjnCACLK4nYebqzLGvUTJrfDxstNFvUGpC7lBv6FiCOLaSEO7zO6nNkg7wxJLZKFxLCeCF6NU7
 72OmuRZ/bnCiocCO59GGwD6cK4Ivz8cqS8Cq5Q1mRuu27GmINbec5tklZmR8w4p4PnAm/FEAEvf
 6QQ5ajqa8iEIFggoOKh3wIz6788XQRgjuzGzHqamkc4vcEbiVOI4OJgoa7QJcoJtNwV4u7nsd8O
 /N3LwoTeBsdvbknkF77awWoLjqf6HFIqj8TeHJRN2+AvlKjOe6GTeXf//QuS1Z1oI1s/32vocdd
 EmW2hc1zzkjQ9OcB5V9ZJuYJ1y+JM1qT1SUAE7f2juAlzAWQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: Nkvskid8qHgvqI8brsLfpMKHBIrIXXrr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXxuQsb1rzqio9
 xi/jGdVsCNGZupVJuGTRJDzF7dcenOAhfevQ8ffO6UHBKC70b8R/aqrrRPjRqyhhhK8b65KytV4
 q8H7yI2PxeoZoMVWFsFjlp0gNE1fUHg=
X-Proofpoint-GUID: Nkvskid8qHgvqI8brsLfpMKHBIrIXXrr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX+1NBjcfajD3k
 O1NBx8750ESYbPc1Ub4LR0DYChP5GR10LAPdo/zyLoPTzY8iJ7lABSPUnAkpoglBvnzGN09/pgL
 iM9dYf1s7OvyAmtlbgKtBs3HhNQon69KeYpWqaN7lHmlQ/VkaPHNpma4Cq6pbyrM0lUw/AOLQvf
 isNA1p3kFA9yusElGbEtJlA0eMvXk9bl+4CpU1kkyih4aJGhtntyclJW2THfPtgTaTXVT2me4Zi
 gwrW8vezu5E/mrcSoXDjL8vTO6PZrZcJ+au4VHTKXATu7QVJQUK+C2uVxHRG28lpYuXYGnFoFdO
 wOZSLDsJBxmmoaro7NL6cRwFBb1RHxgJqUGld9JLjJQZbK+E4ADB5XWwcXsMhumqlKt+SrH2mgR
 rmRTTU/VheR04fyOo/Eb6A5HwzgavOyNjaWKNiJZWZZ70vOvIOhhsB7qPxP67FnIHpPOnos8DLr
 pysXOwGEFRWNIwNWt5w==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b2666cb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=iSqtJsaWCaQ-tE2kz_kA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

Describe the LCDB block providing the LCD bias rails. Leave empty
regulator nodes, forcing board files to provide correct voltage.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/pm8150l.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm8150l.dtsi b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
index 3911d6d0d2e2..8d2136d165b1 100644
--- a/arch/arm64/boot/dts/qcom/pm8150l.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
@@ -141,5 +141,19 @@ pm8150l_wled: leds@d800 {
 
 			status = "disabled";
 		};
+
+		pm8150l_lcdb: regulator@ec00 {
+			compatible = "qcom,pm8150l-lcdb";
+			reg = <0xec00>;
+			interrupts = <0x5 0xec 0x1 IRQ_TYPE_EDGE_RISING>;
+
+			status = "disabled";
+
+			pm8150l_lcdb_ldo: ldo {
+			};
+
+			pm8150l_lcdb_ncp: ncp {
+			};
+		};
 	};
 };

-- 
2.47.3


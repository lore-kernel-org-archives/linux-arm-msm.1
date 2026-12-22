Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908770;
	b=MLbviTBkcoaYQu9DzGYMsZidX2BCmcpjH7vJ57pE6B6WvYVmNQHUmOkwv4RzVzNDIIHZ
	 T1y8Mk/BjCN2UVKfNjm2KPBFGjQ2fuR8HPchf+lCXtckCTNwKHPOSQmM8BtT1j5ParpLx
	 CD6MKOffp/+8HJDUhQQ3oWqAXPsVqjQTIIo0o2MQC+W3QCBIS/53O4LERiQJeMq9PD6V8
	 rU9HyOHyzG+bcqkxg2sCDuTT5py2t6cgdwn2NkP3HzX9TCf/kb9kcCTf0wmwrbHF9GtA5
	 fVedqeMC7ZM7CGVT6d/2pEedIMMytW7o65PlPEIIPgvTP8LVVcC49bJfM2Z1BPEx0WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yYLdoLvo65+Q7uC+aylp5mCLf4r814PsQ8WYlVZ+3RE=;
	b=V5Ord8I0rgLsypnn8jy4POL/XOAdhfFHDrahtHhkRbHu1j5RZbzPGrct2elV0ZkFfsEM
	 dYAXs5ZXEZtqTP2KwGkRB/gykqZlOzk3PV8ex5L5UAdrO5Vq1/rU7sOXsVfll3+3agg5m
	 mhvQ5vlA5xvaIpFrMR0zKLS6MxJ+YDFLooCz7Jdxnmz0zz7tRkwGnq04wQaeOdqLH1Ezr
	 UFk2trbiB7QZ3MYbyPZ87GJ83bmzadr619jeEHc+HabwgRXguAO4YFKEZsvg03ixufkTX
	 ycsBEi0KzZBF8rT1exB0mtBH4p0biQY/K3uvCBMuB//rBl0lDHnP2KWP0D7avF/WXaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AW6efYpm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RY3GSJlg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27C960A3803
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27C960A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AW6efYpm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RY3GSJlg
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kKxa510537
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:06:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yYLdoLvo65+Q7uC+aylp5mCLf4r814PsQ8WYlVZ+3RE=; b=AW6efYpmBdftRxis
	J9WZXTgfAk/ZS+VppVcQEDctOLr8i4pCZqfGS5lFvoLsiD1rNlSvpoPxX4g1S4e6
	LfiXwxwbtTp1S2Q4aqVPjej3cpG2TygStsUmzANQmyIAHY2uraaXKuMMe/4aG53R
	1UVqRMs3CFgJ5ipsvoBlt8wQEYoJj7EwdNyiR2B3olSXZ18mJRZ5haxA+eNQfR63
	XjsXLKknC3J28dWuIIKEMzmj6DRKkFzhAca6UtlJoi0dOgrz95u7mfoCkapIqi0G
	ZmoDqF8xUXv/mfIhxii9DmjOSiWnKlYZJvgoJdC2SNJd9csWgOX3azg1Qk4IcOcI
	TW1aAg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnguww-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:06:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953fd87160fso17042885a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908768; x=1798513568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYLdoLvo65+Q7uC+aylp5mCLf4r814PsQ8WYlVZ+3RE=;
        b=RY3GSJlg415sqPuNEAuVq+wikweqdLZRVp8wrF//z/L1Up9a22aP56m0lQzaSD7xp4
         ugjWPOpg6IjuYtIOKLNB5UwpdoloKus/xk5bZ3sOV9ejS9AOWz3vjF+D9e2vxAuPu5Tz
         YzIHbM1DZAgHNe5zdTJkpitJkFxE60GqE1SIwKo2yYE4Ou3M9w/3UkNXUor3lD2tZrBv
         HFF/srrRwWGOV6z3yUOlcsucOEwEZnXxqFgPt2N5ad6qgnMBiPj0y4kYYhoUP/LSq4zp
         skukDMC3m5b5B7G6b9E/XmOCOEmLGDoAUyr/dI0EYyLRRwH7lCzzuygX5wxBCuJG38qD
         evyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908768; x=1798513568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yYLdoLvo65+Q7uC+aylp5mCLf4r814PsQ8WYlVZ+3RE=;
        b=NnUtzuZmtXwNhScA2Z+Sz+chgzv644YYzZxHW5isTpGtlk5b0A3J2bLMzLBQCkjWYp
         7F9RHVpTjShkchdbiVcFY55gOTMW40Oa9TXTi2/o+LNOC+SwsOuhvIBTv0H9d4l/mpSs
         iz57eZGE6n1XlWPSdNbLjPzk08IrwKuPi8YNTKOuBtIMUZwVAKD0ZrCiJ2pX6HkqCs8c
         x5E3ehQKS+IGDCPil3fAoHLYWIi/Hni6eCyaPAFnkcvWGQ+hJeSTB/UyTW2DQqbtsXrt
         AmxRNwLiPdYykcMQzQSAiYrWylGqjZmKuLN0Lk/sY0rvPytFbUufkFebyUoU+vovvM2J
         8+BQ==
X-Forwarded-Encrypted: i=1; AL+hErHFtjABCP1ysdRrcqLnemNLD7r9v+6bfZ+enAIRWcO3bCDZ2PugREVdOJsr0qtSiB7HFpkmoQu2EhnBsLs5@vger.kernel.org
X-Gm-Message-State: AB4q+uHpvawjVQlaKVYLmJw/7BqQhPwF4F3Q94uhPARTINh4aPqWgkVR
	ckAqp7ctbM/pA7y2CJUHg/jv6aQk4nm1LiHw6ht0PNNjLbzXpo95NoFXyaQEaApLgHRp2NcM8cD
	G/K5XW3LsY0k1kjFM97M5kxPanBhkIrF0htxhcyCj7f1LsbnVSsCmpwndx5dSiehLgywp
X-Gm-Gg: AZFdTZdq02MAxQ4FsZEP+AyLKQvBTFIXAGqBCNVqOqg13iQnvjvVATUKSqJU9GbVAyb
	qL2GOVmB2rmADzRGrl4ysF6QGBIXxXbmRtBwSUsS5ginIm8rrOCjPF+K94zZcQx7FkwHgvIOVv+
	JL44gqDD7cBtFJ4ZmWF3cpHm+REMPk8LO+ddGM0DnagCP76QSGhHVFyvN1hzY/KevqttXyIAKot
	ME4fWbJ3dVBe1DMDOKd34tJa1qRlHtoaeYU9litXC7Fd2YRtlcXUDOSzQUzK535MuMCdRLostdf
	JB61s1LJ4n7CN9R0Zdj6sjDQSv+4nRQnJoD9HVCUISmX2F0rMgcIlATGbY6HcgjBgArK2Pvwm1I
	xBkmgZeM5UcJ/HjG9y6lfw84h6bSQ2MM3SLB5jtpGZ6asn10XQ9W5YwohG3ayZZQRcwYKTNWMF8
	4V6Rf6AImYal/s1KaZPz4H2FOBFJ7YwF52Jz29GFg01yRz9ikldQ17H02ZIcPR2GWoTA/hfwRC
X-Received: by 2002:a05:620a:a49a:b0:949:bd26:9334 with SMTP id af79cd13be357-9562ba39584mr83032585a.37.1797908768115;
        Mon, 21 Dec 2026 19:06:08 -0800 (PST)
X-Received: by 2002:a05:620a:a49a:b0:949:bd26:9334 with SMTP id af79cd13be357-9562ba39584mr83030585a.37.1797908767701;
        Mon, 21 Dec 2026 19:06:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:06:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:39 +0200
Subject: [PATCH v2 7/7] media: venus: hfi_parser: use struct_size() for the
 property sizes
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
Message-Id: <20261222-venus-8996-v2-7-08c60b614b83@oss.qualcomm.com>
References: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
In-Reply-To: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1662;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BtveES8MGSRjbXzu7x65eSLl5l7I1xPOQJrLQB5ADI8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKekFCRqeBcevBlm+jyDG9wN/hKV4tFsU/3Aei
 1UtjzPojDiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaynpBQAKCRCLPIo+Aiko
 1QjYB/995oW1n6Aw6SVepLFIA52ZO6u4HTesOtaVNCgpSahfUmwWrp7Qtp+rsfgqrvPwhFPWsiP
 CtZlH5Up4EEr7d4SQvspWsDnZ1aDcJM9jSpRs0TQ412muPwkwSPG/8vIlo+UeyV1aoGbDyxevS5
 kfWmL+Xy7UaqwAkluqrDSRjfGRgaEQYmtXxEYNiVJ5+rwHer2obrYvEQ+cum1yfnSNUbkKg22MP
 Mf/cyj3yrZ3MlDGotABOHA6ZKWL37wOmSe3guobhFMvv9cKk6oLmskvOw+0HHk5gglPrx6ulmDn
 UBNZzjsZaU19GjrdxjpTFQY5AydPFEb1fMMTh14vWP87BvW3
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: KkQSrLBAERg-_yvP4O9NI62dJNWU1JWE
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b29e921 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=mEIORkzCgtBcBt5d4L8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfXxSbgH+nh+8/4
 EY9yYeWQPqvBNmSfGcPWi/lGSC6oZ4YpsEiSe3BdxToapioqdiL7ZVC/AHo8PRIPh41jHpZvSz4
 mPRpbD2KPzsI4Y8Yif45lbaTIMjNlBM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX+TNX1Nt1TAJb
 IS9NV0xrhhs0pabP1GBhT3M53uifXJTsPb39+pLV63pxAGETL81uI6pKmgQK6Qj5MNMNHlP3iBr
 s7gx7JJlLAm8DaThBv88pl0iMeEHUcTFklQPAXj5fJfw62r8c/IIAhliUQ42ZErYspA0cY/vFE8
 TeITRC2vCVYCUMCoCIQzk7flVKVGzubgU8VA0Oe8xhp6X87Fhvdm4YREznibRNv0lbWk8nRp1G9
 KIdrxb0fW3v0KRJb4U9Zxf9rdHmNXFkICkfUNjD5F5PSA2UEvN6e+gKIOq6LyACgmehZ8TmYPfr
 FduZCwgHSVS4Mj5+IqBQOfCYnRtWuZXFNgd9ZOkbDFH/xvJVW4+aK2WBRUawWwCLEsuHGqVoEf2
 ZYu9Gi8SUqNdCRPhvfnEouDpzRCV2GyHr0Ose/HGpUb2J3e75BfM4eGX1UfGQxJ9EJ7VBks6NfV
 lzVJe1jzf4MMgBzeAvw==
X-Proofpoint-GUID: KkQSrLBAERg-_yvP4O9NI62dJNWU1JWE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220009

parse_caps() and parse_alloc_mode() open-code the length of their
flexible array payloads, multiplying the entry count by the entry size
and adding the header by hand, with parse_caps() spelling its header as
sizeof(u32) rather than taking it from struct hfi_capabilities.

Use struct_size(), which derives both from the structure layout.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/hfi_parser.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/hfi_parser.c b/drivers/media/platform/qcom/venus/hfi_parser.c
index d07845f37c55..4f6b09ca61af 100644
--- a/drivers/media/platform/qcom/venus/hfi_parser.c
+++ b/drivers/media/platform/qcom/venus/hfi_parser.c
@@ -6,6 +6,7 @@
  */
 #include <linux/bitops.h>
 #include <linux/kernel.h>
+#include <linux/overflow.h>
 
 #include "core.h"
 #include "hfi_helper.h"
@@ -85,7 +86,7 @@ parse_alloc_mode(struct venus_core *core, u32 codecs, u32 domain, void *data)
 		type++;
 	}
 
-	return mode->num_entries * sizeof(u32) + sizeof(*mode);
+	return struct_size(mode, data, mode->num_entries);
 }
 
 static void fill_profile_level(struct hfi_plat_caps *cap, const void *data,
@@ -146,7 +147,7 @@ parse_caps(struct venus_core *core, u32 codecs, u32 domain, void *data)
 	for_each_codec(core->caps, ARRAY_SIZE(core->caps), codecs, domain,
 		       fill_caps, caps_arr, num_caps);
 
-	return num_caps * sizeof(*cap) + sizeof(u32);
+	return struct_size(caps, data, num_caps);
 }
 
 static void fill_raw_fmts(struct hfi_plat_caps *cap, const void *fmts,

-- 
2.47.3


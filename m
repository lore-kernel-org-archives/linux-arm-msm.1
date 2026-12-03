Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316831;
	b=Jn/m7vUCcM/BBGiab3T7Rr8laONJse//17Srylq19fBS/2Mm9SiJZFFMmjByIvStl1/6
	 CGWphGuSYPniAXCvKdu+P+EMgXa04ybStygHVYriLnBr0aG+kXhlVqv899xZvneH6ypt3
	 Qj8FJAkEnuYGNM7rnPXCTjy+0mkHZefEeDYqd3O01Fu0YTNpMdgLrOx16iEVAqtZjQ5ZS
	 aTywqEe/zq8Y+gI7anu0m8nasn9GhVhjhTB157PoNxFlOsPfm9tqL1EreiQwodEemL+gS
	 TJsqNbrxYbbL7L/cMvgh1sbZ/LEh7bwLElRZ1qnld5o1hd77lUAMZ2Hc31foxD4MFWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K8F6NOXZbO5+aBuyxtstfEHLDrLabiSsP+3Vy3TAHes=;
	b=ejfcSPwSME7Hkb517VOY6n/kKaCbS6H+v05jiBrfwl2819hRuNKn39rBX3RzPF1IZxZQ
	 KtAyKlkwZtgVwlmAfR/JQQQz+npXMcrEG89YDRviS7AfEhu1HIpm+QlKVGOYAq2u6gymN
	 pYZu2m1A1l0UFxm4C9cgQLNqyxpzTbVZJE/28Ce7oB9h8Cu8eMDtw3rLwIrfr/RyiKMow
	 Wxt3Z/pVE2xGp75r+3hYx/kDR9i5Q3DpZolPEGGZ+ETEZ6c7+GN6QywZgY7mG5wfnlbi1
	 EPUPOdTEdtNPF+bREyMFkU+2xJIizYsyo00Pa7AqolXQ3fD9rfiG9M7RuXNSnS2K/vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LeBMoU9H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5H3WmSY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D1560A262E
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D1560A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LeBMoU9H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5H3WmSY
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmNPC1101123
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K8F6NOXZbO5+aBuyxtstfEHLDrLabiSsP+3Vy3TAHes=; b=LeBMoU9HbhjVR3Pg
	lJY8CYtaTAFAW9Q1U/sL1/Nw76g9uiW2Y2oNBFTtNZVCTOuUEPFRFwHckwW7en0L
	BgppYgw10Lx2epS0lZokqd33AFjlqt2mbnLzt4m5+Vi582q+2bL7Cznc1jMepS5o
	s+C5mmZ3sbIVqaB2OHsYvJduc4Sd0P1LIeTYiwF6YEzbnpHLxddU1yHR/+cpkaCu
	z+BZzQyGAJZqeSV7UN+8RUJusOlFnz29PmyWtlGbpVtZrgBy1SUMAzm+pl+ZQ84l
	hIgew2EszDqpfpy+BJsgIDxG/xybs/0/LbxRPSNWIBN22Pq35QZezx0zUKqzJLS8
	nDkZKA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqjsv6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:50 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so2156809485a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316830; x=1796921630; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8F6NOXZbO5+aBuyxtstfEHLDrLabiSsP+3Vy3TAHes=;
        b=O5H3WmSYs8BrBT4PZv7ni7HA0ddW92rrYQPOMdNEhOe/MLf9C9lhIL4zYbnhN0Kar3
         HmA2VVjn56IIEBcLAyIZ5IgAv+6idd/jKO/bJu3yGbrvAPggecyFyp2KMhRno8hHYXwM
         dNnWXHBBf8rBuJhGhf8OcDYo9WKGfYiR/2fyqpD1wAP+QceMi4E8OopLeLLuHqCP+DhM
         5/Q9S4JIzaHYhKaM+0dZMG8e9WPGJYNroZHzPJyPI7o6NC4lpBB30l7qbxWok3MapZox
         VqVTkzoz5PJqSjkl/DTfST48NQkf6F8paVUuCOEd2t/mVnEf7v4i+T8agRnlF2fQkash
         2EDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316830; x=1796921630;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8F6NOXZbO5+aBuyxtstfEHLDrLabiSsP+3Vy3TAHes=;
        b=cbspuX4BBAWiWg8coE5U0Cp2xOkZl5vppM4IIvknOYRZRgZBVsvaPByeYiARLhEuZU
         5guy3qfNojqDE91OH7sVuchU6YXzlC0PtwbKz6kvwI9JCbJw4PfEwf0jgJM9jeQHRjwP
         qzSi3ZmvPcebUQDjsCv6SZcvzfvgYy6TpAW62gOq8BEtc4CpszgaGvtbnyUJm4XWNtUp
         ++8KkcQgYFoGcv5+3So0QZQkVIk9FCst+D2dgu8I/qkj1bud/13cYLvd7JZgx4tzIUvr
         PtUsmpqyUHtkY/1RepEf4YzOzUizzdjNu9qi9gt0BV/vF41pja8s1KNBi4iAQcQzlZn6
         qJWA==
X-Forwarded-Encrypted: i=1; AL+hErGcT1or9wDW2nQQjOqwMU+9r6O7UTAt0iLD7wxfQ+5/6P2KvvoNxnl/+0e3vZgxjkd06ytB9EL+7QjtVO0a@vger.kernel.org
X-Gm-Message-State: APuU4Z92sc3uoWw7+suGrrGvArULcfc/gJS+pkKzw0yioxZ0snu/YuYd
	4DOnixTnMLLcTRfCoIt0K/P547hgGuI4wqJmpCK4iINoW6NjWrZY6+BA9uuzpzgnFkhoL5bewTr
	htXsTYqxpogUzgzWpuLEJ2eTKl+lwjyKYCxtgRPFpcex/AFyCLBNQjZmUFtXkkvK8Rapf
X-Gm-Gg: AZFdTZcEEFOcs4z8BD6+1zgXzULhK3wjRZHSBeQLScm9pdBJMgv9tW911aKfoGXP4H5
	vJ00AKJTB4M4ovK5leLGBaO/nWLk7/6SQk5FwRM8Q6dIej6nvYej7t/Ku/ChTFxugR/NuB/PRFG
	vYSEXzn1kBym/W/oFHM6GsFgXtl84u8RPN4jC+KBgOlmk9r2pTxgcYqrNdJv5kVQdfcm9OJSUoq
	2dDv0abdyKgibLDNICo0cgw+CHumw/j5AHHdkSGskD/RZuqCh5jwnZyV55tGxALtCn/z9+CjIcu
	4oW4Jk3VxTH8ZUgxXHMyfYK8jfo/nmfeptGRPDbz4PqFlnWWLLerdV5pS6FNKGx7NcsP/jhHuly
	IEF542iNPOPK6YfPDWMGeU3eHKyowzui7P6YhSS6KAUCbbilTnOh7MYfEPFSofBKNta++DPtLAH
	9xTt1E79YzNP3kZbQGk988Df+JoBhZkYcU191R4gQiK+cWDXGalWApSK1u4ZSKNmgXRtwr073l4
	MQ1GgAa9IxC8u87qxbJW8ULtnKV
X-Received: by 2002:a05:620a:2a05:b0:93e:942f:b8b1 with SMTP id af79cd13be357-949bab0eb61mr8586291585a.64.1796316829777;
        Thu, 03 Dec 2026 08:53:49 -0800 (PST)
X-Received: by 2002:a05:620a:2a05:b0:93e:942f:b8b1 with SMTP id af79cd13be357-949bab0eb61mr8586287485a.64.1796316829238;
        Thu, 03 Dec 2026 08:53:49 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:48 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:42 +0100
Subject: [PATCH v4 07/14] media: qcom: camss: csid-gen3: Report the
 hardware SOF timestamp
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
Message-Id: <20261203-camss-hw-ts-v4-7-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX2VA/KKj5o8v/
 ZNxsVUQhzROuXmnJ7kR03DW0xodVPdNJ16XNVDAmS6W90qSc/uDaDxS9GeDoNTEEhAiP9B+V5xq
 aCPrm/JbP4REmSkyb++w+FMKWqZo4c9oExq0FMTf+sDgYidUn18M94VMTU8utagxFJyqyx52ibU
 QrLlr5m+BmLS9IwsjEfTt9k62aoSB7/MmJbYM/QcVPqNF1J6aBVMhD2iPvxsC4p1V2y9MUCH3kK
 Wik+uRmHse72zl1b8HfFewaMZ4ithnhKCkeTA8qZekR1fOBwnBtlj/XbbxuxK6lUe5Z/zFprxLB
 1QGPTUNEd4l94kd/oiqMRURPiQ/zXlichjyS/+iJhjFz9xQuSyN8cOJGmY/RuMqNTvrioCIBIFK
 WDROapfDf5T1yRwf0qpoMiPTVlffelSAEuBVrXZS7pEzNOKskYq6iml0eLj5d9SMp/7ezeptMmN
 9SqbIm+Fr809f8Ct+zg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX/Mn/3PLaOZIi
 2yA+FukIMVG5cLHFn3xDCVijAf2lSRyERAtkfrS1kyYr3rGir/XQcdtTY+qVvGEMakxW8Cx6GzW
 GWm0mgmFkPgxhP7tYq1lmryPZm77yjE=
X-Proofpoint-GUID: BD1WJViFP8xKFwLxsXh85LvwBvcn1jVD
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b119e9e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=uYcjsKY6Ai37ZVY45MYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: BD1WJViFP8xKFwLxsXh85LvwBvcn1jVD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

The CSID latches the ARM architected counter into TIMESTAMP_CURR0/1_SOF
on every start of frame. Implement the sof_ts operation so that the
value is used for the frame sync event and the buffer timestamp, instead
of the time at which the interrupt happened to be serviced.

The register pair is latched, not free running, so the two halves belong
to the same SOF whatever the read order.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen3.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
index 5dce6f722d05817f43341d22560cbe32def08cf0..5da77dcd3471033525f6fecde547892fff5965a8 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
@@ -118,6 +118,12 @@
 #define CSID_RDI_IRQ_SUBSAMPLE_PERIOD(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
 							(0x34C + 0x100 * (rdi)) :\
 							(0x54C + 0x100 * (rdi)))
+#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
+							(0x394 + 0x100 * (rdi)) :\
+							(0x594 + 0x100 * (rdi)))
+#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
+							(0x398 + 0x100 * (rdi)) :\
+							(0x598 + 0x100 * (rdi)))
 #define CSI2_RX_CFG0_PHY_SEL_BASE_IDX	1
 
 static void __csid_configure_rx(struct csid_device *csid,
@@ -391,12 +397,27 @@ static void csid_subdev_init(struct csid_device *csid)
 	csid->testgen.nmodes = CSID_PAYLOAD_MODE_DISABLED;
 }
 
+static u64 csid_sof_ts(struct csid_device *csid, unsigned int rdi)
+{
+	u32 lo, hi;
+
+	/*
+	 * The pair is latched on SOF rather than counting, so it can be read
+	 * one word at a time without tearing.
+	 */
+	lo = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR0_SOF(rdi));
+	hi = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR1_SOF(rdi));
+
+	return ((u64)hi << 32) | lo;
+}
+
 const struct csid_hw_ops csid_ops_gen3 = {
 	.configure_stream = csid_configure_stream,
 	.configure_testgen_pattern = csid_configure_testgen_pattern,
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 	.reg_update = csid_subdev_reg_update,

-- 
2.34.1


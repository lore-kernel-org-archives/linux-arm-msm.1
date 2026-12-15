Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330306;
	b=XcjaJHWP3qevPIZPFqeSvyWPahRK53GiDKnYSHmtPmVavlEv1NUHGrL0rSJ2oAoVTpuw
	 6nIw0vpUetz7BvsNdFo0Chs71Ypc+bKcCyjVICt0RQeTau+Q4am70I6AzSKucbS0uI33N
	 ah4ri3HGMTXQwTkbWmvaEXVksO4RLB1DKsmA9qsmydftVhajMw5Bsb8KsXgEBxJJ1Z7Z2
	 lOrA5e5TyLfmicY2EQUvwZ/lnJoK4iDtvTEl7GsxYx+Iox+tY2GALNJjEiiotmIgES1xg
	 t5lRyoDQrDPsbwmSzsax01JST7oS0G8OpM6VHHwAxAlzxxsHyzfjUGczPRHdIKlPNsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zp9DICDbvb2RJyENIHvCaujDv4BDmAnM9auYg/zLSHo=;
	b=QVuFmjGGGeHtkCCPwEDqWEdYgULNaIsWRZYAKMa8+icoMi+fXhD0RJ7Gizz+7jKmAyZg
	 7vd4dGYS1cYktnRu8xgAVOE682U0DxlnIwMPfpsZFmJRJ/V+5lTjNeoHbSgLWOATRwHj4
	 q/vE2nABc17P0e2VXSsBrh+RqCIE0M++Ugmm0xHEC8i5b4/iPK0T4bco0YRWdH0X8Htpl
	 zEEYOfHQqeKJYnoIBCNEG1MZZSZpajx+DPYoCv2gFQoPr7U0qkrySDAsELD+8r/smTLns
	 hNOqOrN7B39qYXT0jt4P2v5FFGt8IqvNt9zug+0lL5JWhiYilbn7oVjfdMh0C15BhHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y77WNJ2+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+6FfdO5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DBD606A6B5
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8DBD606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y77WNJ2+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+6FfdO5
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAKoYS1465320
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zp9DICDbvb2RJyENIHvCaujDv4BDmAnM9auYg/zLSHo=; b=Y77WNJ2+XP3uImkm
	/TJCnjBSp/4ydQ7VGK2SNYmddqvmASZTdyO2uzKA74H9Nnu6G4Csx+F1btQQa68G
	r+6ro/wY/qJtVGTliXS8M9962y7WeWwE8ZqHPBZu1kE5y2jwL/YAw3DnAypisSqO
	fe00xRz1bw++WuXjYtlp1JEAjaUMUeG6silpuhUUnL7y6Pfg9Iya5Q7VC3B5eLfL
	xUfBR8RRbl42UrrV+lC887gm3TDuab0x22cRvrLkzIuiwtGNo4HLPkifK6jlpUgN
	niJgrPapMwWqXJmBqoEUpPvtBhG0TKy70WbPdZf2bKpbtESXObYisvqnN2iWNGBA
	d78Q2A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41baq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:05 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d53d0bd3dso7872141cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330304; x=1797935104; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zp9DICDbvb2RJyENIHvCaujDv4BDmAnM9auYg/zLSHo=;
        b=b+6FfdO5ctQJCnl//AKUJuFEof9yA/68LfpfmdwtIbrn185LUSZk5AFFDAVsPsMesn
         EJ0XGVlqcm+zjRhfHTSc6Rq+xwU933GIvLtwIvpzF2DFAklQUhbI5KXyDnRROe4l7g5l
         uGp7vQAtGqC3anFN48vCBDXk9GSifhq7UjQLOxqT6vUGAP8F7whmfZZ8OqIVOGlj+/uv
         mO5B0A20mCZZ7O8jGwHMzBusWOct1JjZeMF9XvmqF3i4T9n3MoAtvPJ1I4Mi7HKJjXs0
         frCU8JZfswSYbmplH74LU1d5K21ToGu0t5NDlJ0lJAUY5nJpiZlagoFs7CZFPHmvCn41
         YNEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330304; x=1797935104;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zp9DICDbvb2RJyENIHvCaujDv4BDmAnM9auYg/zLSHo=;
        b=gWUFpxmgaXFAN+sLfnxcRLpSp9yA25fHx9na1wlcUpZjOzNfVYP5ucrakiVeZSh2rn
         TTCTwnIp8YszIr2vBCc4FegB2GBZZSo9O6xEIV2Httd8WXGZwAHr3j3fKVpLQmrBdhEl
         6hiGnRJYodkzCaVXdUZ49RHOBNDhONF+CkmHHrDLbnamk0vUiww/Ko4uHYB8UAgD0n1/
         6dkJC+P7Z9hcM2C3O93Pi1xtSClkUur6qfjsuvlcHBD9yVN+E4cI25MyHU23GodJJzPL
         1XhZ60YfumTX925LpSqMOL1OsaCsoOCfHkOaP51/Y+ZkkZAxWKg/24Rjtzg9B9wTX5T0
         +S+Q==
X-Forwarded-Encrypted: i=1; AL+hErE87ZNbRI/XlO1SHakrMqav1yMHZnEqlyNWtTWRekZleoTwuDHyDNkHuzVsllyTyGa1KWGnw4eoUw8Ovp2M@vger.kernel.org
X-Gm-Message-State: APuU4Z8g5rz5p+H3E+Y6AJDIz2j/jDUXEGy/IezGFIrB8Nrkli4csHoH
	VegmkmSol8ffiOr1CaVdcvHnQYG9vj4+SfvyQqQW9Jxh1X7iNdI8uY4vpn84y8s5BdhnXVts9R5
	7jNIsGKrsktcNGmaEnWsrn+ntOGbP8MsvpcZLS8sndFNsZt9d6A8d9MqTP5rZA+JqyS57uxP0wf
	R1JCU=
X-Gm-Gg: AZFdTZc8Ui5Jkfqyf1Drm2qNXWbzGcgo/mTNpyN0++xkHhL+Vi4tdLTeSr/dkvdR4B/
	4SLknTcGgrJrjE3DCuSHt37no6c3rfFbMtGVOs7SWgm4VXOcl40ZGpauNRX+MWNA5FIMuNFA59O
	QlZNhA16FsVb9bnvBCZwRblAdLk0H6GKMK1XLirC4qxDdabPY+eVvGNt50VxRQggvOAl7qncgQ+
	WiurosIpH4du08VeFYAjgmB/bzgfp7Fqa48OPCLSr8sUSSS/oyuidipO8fIs/0ibPiX6flTtKHP
	USNtzSF8IEkZfSVdbVy0e9yfNljVNL0WsL53s3cS+KebKjKF/9B/sv5lHOyqIEoA9n0isudDYI+
	CY2A57DeshFqpoU+6ZaX5/oY8CwfNC3ggUXCzVNnZF/l/5FmoJD6ijHUm/F56duBNx7bkvuQPNU
	/sLaB6f6O4N4iUi1BRZlc3CUF5Essg3Mxoz51uQUk5EoA2y6J2CyG9zgJeGOwPk0UqXbIariJ8G
	T9pXVRhgUZ9I0uIjJdy6Mge12yyihteCAVUULQ=
X-Received: by 2002:a05:622a:1a8e:b0:55e:e89:9f32 with SMTP id d75a77b69052e-5603008d3edmr31261341cf.37.1797330303954;
        Tue, 15 Dec 2026 02:25:03 -0800 (PST)
X-Received: by 2002:a05:622a:1a8e:b0:55e:e89:9f32 with SMTP id d75a77b69052e-5603008d3edmr31261041cf.37.1797330303519;
        Tue, 15 Dec 2026 02:25:03 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:02 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:55 +0100
Subject: [PATCH v5 04/15] media: camss: Define timestamp registers for
 csid-gen2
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
Message-Id: <20261215-camss-hw-ts-v5-4-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211581 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=3Wk6MWIrbtHnLGL1blMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: CNHKstGQyJ7Iw9UTf8flfUMUWUdB61pz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXyxfluK4Ny83Q
 CTyFB7QM7MrllK5oMxETmnVzJvtITL06zf+6oe+6wbNvUFyNwZgB4kYzpaHcuX0pGRwxwRm2m5d
 fXEKCS3aABN6Pcu0mAiR05K3VnSkhc82qsynSUhWiU3Hr1yD7Fa2OW6E5Qe2QX8pJE8zEZMzcFc
 aGbXYKFzzfM8RdphodTDr+RA3Wgk8mKt6gpxlFjYvPEc5TYvZq/apu2kOKGszifuBF9DdqhCc92
 f0SKPWgSJ+yvmIyC8sc76mwohI5LQUWm+LcE6MQLBboBX0HgtXDqVx42yW25xCp3NNLrwLvy3lh
 LlLYkdc1TVErFa55yMSgKJEvvzwK9qkHkpLD/SW0zWd8CRQbRnBQbqrKDMeF2gfhNGbh5QIXQZI
 WAYFwHl0dIJ03DcBkykwDtRVcquJRDTeXOSzCwPUP9rO6gqhgmed6VUYs9hXZ4u/eN+6BaD4m5d
 EmwvfZNdMaIFyStM/8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX+78noXWjgf/j
 Der6UJQnXzkclrd1mj4TWNZd+7msdx0s0xXr78/stIhs6YXyXKqPzxpKf44xzYlTW9hUQpPrIk7
 ywcocFVRHBgXOipwNxgxgfR0suxGJEw=
X-Proofpoint-GUID: CNHKstGQyJ7Iw9UTf8flfUMUWUdB61pz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

Timestamp registers inside of the CSID block are available at different
offsets from the CSID base depending on whether the CSID is lite or not.

Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen2.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
index 44c6c214f50be13dfbb8ba5d9e2e16964ded9ef6..429576b108c5292888c527633d9ac19682d06377 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
@@ -121,6 +121,22 @@
 							+ 0x100 * (rdi))
 #define CSID_RDI_RPP_LINE_DROP_PERIOD(rdi)		((csid_is_lite(csid) ? 0x230 : 0x330)\
 							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)		((csid_is_lite(csid) ? 0x290 : 0x390)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)		((csid_is_lite(csid) ? 0x294 : 0x394)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV0_SOF(rdi)		((csid_is_lite(csid) ? 0x298 : 0x398)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV1_SOF(rdi)		((csid_is_lite(csid) ? 0x29C : 0x39C)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A0 : 0x3A0)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR1_EOF(rdi)		((csid_is_lite(csid) ? 0x2A4 : 0x3A4)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A8 : 0x3A8)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV1_EOF(rdi)		((csid_is_lite(csid) ? 0x2AC : 0x3AC)\
+							+ 0x100 * (rdi))
 
 #define CSID_TPG_CTRL		0x600
 #define		TPG_CTRL_TEST_EN		0

-- 
2.34.1


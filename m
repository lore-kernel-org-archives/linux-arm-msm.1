Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761081;
	b=3DTNU1zegBbn7cqdkmRVKD+airiG3H30e/sTnwweitHf11epPsN/KfePnttKSlEhDzYl
	 KCRKq7hVnqSnl9zxAOpsdeOBGX5BI4IOeP0/p4ailHqIYrtMnX73JoDLUd7fMXnUEhxoY
	 R/hUnMplOlH0XPRzfVEVSJH/OPu56GihhgAbu/vLz9d516soP/9h5kn2ezdYr1F5xeAKX
	 pgUx1CnM0EegkD2YDcw/QW1PZ/+MCD8BKis+NsMUEPiUDq7Ya3HpynQf3m8lL6Ob0CAgK
	 j8UAQX0B5CE/pY9Tc7sUB76Ie4id5aQw0ZBkVqXFk7aOo3Jehx4GW+Sl8iU1HTdBbww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M3itsiKI2ebOTKwKrJdodJbe+HzffqyU9kTK1vv/djo=;
	b=26oBayFdsP9GpwfbLHxxlpNPIdi344iudzt7a4PKjCIuCwW6mWhuq9ol+6NSYsoK/4bH
	 qeqiMXh9FZdsakM0czbmqkHVivXIOYupIxRNv0RXfMmhGzIQ4LEWIsx6LwHd6dAauhLIl
	 Avxvtz+5W3g4LdN32xpGLsUdIVDETubC6yx9KJMQxiKk3mwDcAGmcsq+omwELnnV8ZuRD
	 7Zm3clMgRM88NQE/l48t6IBRza4JqsvFtVQtB0lHf+TFbyyhCl0+QIaM4NaF8Kg1VOV35
	 QhkgLpm8KaxJ/SnIwuhkOo12t2KPV3N89fk1qhBkmfX5j6d9JVhE86UIAA5YL2RLDpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T03cOP4k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850A9606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 20:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 850A9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T03cOP4k
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Jrpi51789277;
	Tue, 8 Dec 2026 20:17:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=M3itsiKI2eb
	OTKwKrJdodJbe+HzffqyU9kTK1vv/djo=; b=T03cOP4kf4FD0XFG/PppPbces35
	PXIbFvDIMNWgJzchBiDQL5Y+ykmePVrDC0jDnDgmH8G2hPmD/2VaJPXdf8uBusnv
	hOrLMSiQikqXQ1WaQw4twcP3LZITvXISS7SwQc5RwzLB9+SxBwvKuKPCz54ofjeT
	Q4ZoKzSZ2uUpZ20nMmIWjDTuZar4tKvdmME2Dm0Ajg8lX04H7Aaw61V4iWSffBlS
	zIvQH4UjIuHM2NEWrPmg5/pbie9gBnFU/ddwYuqbXb8CykV5CqSNDEByFSdM6PL2
	61hxS4kTReJq/IW0YekuUTG8IDrGsKoEfmbN+LR5f0dLkvkQZT+5ENkUtvg==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf202yy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 20:17:57 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KHrgn3328360;
	Tue, 8 Dec 2026 20:17:53 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-pkumpatl-hyd.qualcomm.com [10.147.245.204])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B8KHrjH3328351
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 20:17:53 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 3914174)
	id 6705D636; Wed,  9 Dec 2026 01:47:53 +0530 (+0530)
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v3 1/1] soc: qcom: pd-mapper: Add support for Qualcomm Maili pd-mapper
Date: Wed,  9 Dec 2026 01:47:50 +0530
Message-Id: <20261208201750.4009234-2-prasad.kumpatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208201750.4009234-1-prasad.kumpatla@oss.qualcomm.com>
References: <20261208201750.4009234-1-prasad.kumpatla@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: uLbKjCfQp0LxBF_CLmaQpSBBdrwhgDan
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b1865f5 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=GZwwcC8q3W0PmOCLCToA:9
X-Proofpoint-ORIG-GUID: uLbKjCfQp0LxBF_CLmaQpSBBdrwhgDan
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MyBTYWx0ZWRfX7PnLl2kh8QGF
 6yMYCpk8FXkW4/uoqPiiQSaOe3sx2vregLwXYYOOfhxHB16UWgoSmnSNMCUz6SvJLBe9CTRXlUf
 THL1R99FxkvMCfvmqfD/DmiCmnIZ5P00pASEIeLJXhS3J2dKzVxy2LB3MDqTnYVzZ2zDKLMrOhm
 HsbjBM2cNqb0HRBNAAYAc9gIeSf2nbVukKTt13Tc2xpFs4tVo0BNARj5inFeyGAkPdIw3N2O9+T
 bvZiopJ/3vEXGYjkcWBgiZiDkcE2rm/5Am+34zgfb3mAVvKxl6BOFFohO41z1WflYp3xg96tktg
 on8Z7w9pQtvGGb8DZS2SAXriMwiDGPamM1SmiOBkxJUW5W7Ji3wqbvbqCySkSN1iEFn5wBrL/3x
 ZfOEdAAd8j69nbcIEKW10h71RhLSA7P6Z60dV/CFY4uwC6YQIWdkeiKfNZOekl3EZsbD36D0Gin
 lX+PmH6i6DgEr6ZzPpw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MyBTYWx0ZWRfX7PYcX5uLfne4
 wuF6vW3vZumdAcZ8xoceHDd24mKz31phH+cgnFlCl4gNPdNyWVh3Bii3aWXzHZFHlgGD0uRfDRK
 TVm4LCysiiy2dLxPgJpRFPlUXEXEWis=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080073

Add support for the Qualcomm Maili SoC to the protection
domain mapper. Maili shares the same protection domain
configuration as Kaanapali, so reuse the existing
Kaanapali domain data.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 0e2b7f4607da..d3f99c1a081b 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -654,6 +654,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,hawi", .data = kaanapali_domains, },
 	{ .compatible = "qcom,kaanapali", .data = kaanapali_domains, },
 	{ .compatible = "qcom,mahua", .data = glymur_domains, },
+	{ .compatible = "qcom,maili", .data = kaanapali_domains, },
 	{ .compatible = "qcom,milos", .data = sm8550_domains, },
 	{ .compatible = "qcom,msm8226", .data = NULL, },
 	{ .compatible = "qcom,msm8909", .data = NULL, },
-- 
2.34.1


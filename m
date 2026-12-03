Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300604;
	b=h6+12oOR0Bw6P2LF/FWfzeDNyMy07TFRegpZjCsKbM0e9mAYqdSN6OI5XCO1Mk+p+iUv
	 5bGQH69Wd0Dq6rAf3rfifFSmy6ucoVXr9Z2EWzWhRb+KT45u+0lohuuoXKlunrZb7q0RP
	 ez819nVtD6GoHSis/Q6SY8zxBmnZ5/UFcxVI2WhGPRljxC52fiUg0sNTGtp5i5qKO/HDd
	 FBcc+JM69Rmh/I2fXhAUzIFuEYi5lcOGyA2be3j/ztASgj13OzI67RbyktF1ezlmK9FCP
	 Iv+LMzGV1jGOjRJNr8NSrtu3ndFdPq609Zj7VpMrZIOhtABaAWBj5sATc+BXL0BIOhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=;
	b=0WduRk0Dy2FT5uGEgqoum9Cc0HNfFKJx2NiQLfxvrPx+HpgUXsRvTj5JgmF/jSIz0g5o
	 Xa5Eqt7YPsKMTMVSpWG8o3IZNlTrTMeSAkD/arEJFfs8w+wFxswRTEuuEnIS3gk0GRVAg
	 mIKRr5LYJsIJbUPKwiWZhiIiJTCO4XnoIcFodBEcW7rOaHxZrRA62hb9Bp1+CN7vEnW11
	 X6Dkc1S+pYfzodAm7jhn5w9Kam7QxWZOpFYqMrgNgmWCs5R6TKVIWtxcZ2pw17CvM6zwJ
	 30l878jMM3X6OzMqNfaqbmVnWCKPVsVYAtUG6FYDpt+E3eRfPqkXxftYIPGf/ee8ZtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qvzl9eZ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rmxzwz7L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748C8606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748C8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qvzl9eZ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rmxzwz7L
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGYGx192160
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=; b=Qvzl9eZ1VvGmIMrV
	rzd3B9oor831s1b2G/gqatUqOKwixMQHh9BZbnZ5dT7Mg8IVnA/C8jXqfZNNAu2m
	T3bIrcFLe6e950XfHRg3kdO3AMnLWoPpxt6hOJvqhvCK3/G9lGSoWcoAeB7g1QEh
	j6JqiEwxmqotSOYoNgp5DvXloOy1nhVWb4jRLcBQNmQICHJWVajh5Kk+kdHY6n10
	ilXS1K5h8YPiI8FiCSMzJxoCtlhws+BHNEH52HvCudKh4td6N0vlsgvxFICkBh+X
	ckJzMv+ftILxnM+khDzptikDLM2AlYzx4BCOn91Fdgr3d6VKfGXUTGcGHttxTkK3
	hEPHSg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrjgs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:23:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so7845633a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300601; x=1796905401; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=;
        b=Rmxzwz7LRb8TsY2STUqO4uT6NZ+PWoZGTFCFySb1u/UZrWJQU1BUCf+oe2Vhda52E7
         Jx0DztJQgRCIKr3giLGRItEv7HLr3FNrV522BYSulxoQJ6fiQcuqPkdMp+vphvc2MkLh
         C36bRt7PwzmCcE+swJ8evK+ekjLqTGY1Bscf3gDAsboF+F6ZZ82yhhvie7spNj26X8y4
         raxsESxRU+g/39Dh186b+hCCmcZdeJyjnQSNNUMylVzhBFrmZgrByvW8F3DZ3B9qrdrm
         dk5FAYfEiOYtqFSOF0KECQzVEmNCk9e+GugySVEwE+PSMecuGBB+CfK3thBNztZFCYGc
         ylDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300601; x=1796905401;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=;
        b=K5JC1XS1XYjP878953AloYa4VwA4GMEaejMuQ0GWy7SV3zFNRA45c5xtD2eJFcVNJH
         eJxW5LPdVSUD0TsZedTPR/vjiqaLNuYhWyysAjzyRGSQujHHBn/JMaAKPSTmEnN2G0HD
         fDkr6mrRkX+K4qASCmwnWiS9G+1bDgvD9QcO8Mka7RLJm1sXz4S39IB+W/iw67yiu6w9
         kTaoqUwsalusNJfGspaO4QxumlwFqVGncRdkuCr8zdu95KnBI6tj4lwOQq91F3iXGTEV
         TBRv27dZUa43m30mzdGJ+qltyFofx1fDHPCDsFChW0bnFvj5i4vIaQu33B2qXipdyKdg
         or0g==
X-Forwarded-Encrypted: i=1; AL+hErHAj+o0yz3LnT61njBV1oCV4UhhpR9qRjMtP8ciOLbv6DmIY2/hpbssKd/dJA5XKp0gFA64vzR/oDpXQInO@vger.kernel.org
X-Gm-Message-State: APuU4Z/ysT0HWvbPKpeWoynrhRR9Mx6YcNz6VdbCLkcOe58rfVscGU9c
	tSrnZ4qEq+UkjXmr6mQvxWzfoF3Oc1C7AEyLfhRH/QmIKpEmvcAq/4QIIGb6JUK8Yxs4L1TJDZj
	FthymQyOCXC3vUIHuANKGyh5pW+Njz51ypvFYX+F/Ir1bhYskGiEa3PQ+d1X0rUrxaEiF
X-Gm-Gg: AZFdTZdeC97e1T/lIVdJ4QlODa1xnhy5p7NoDTUzvH7Nv9t9NQz72VkhzPvG1ip7dJV
	f3Cned09JnK6VPFStCjos8iN2nrcCpgI7RgU9RAI5kLgFLIeV9LI4NIKNBDNjE1XLNvBV+XDyl8
	ltu83Lx6KKZy6N4GfOAeHOUmv9smplEvRn5UInRXmBrBPs4VhoHESllHwdUvgP5Yoc2UiodyQdn
	pmXY0ehv4GafzPuiFCc0yPgQMkKu+8YeDUiELP290tsQHu0oY9Ra85dg2P/o3Fu8M/Hzsw2RsZf
	HneSRf5ZGQ5BxmbwT9smTBX5r8CFPss2hPyTczHQS7bft+cXiaZ3TgosbuttaPIN5uU2xKJI6Gi
	kEcUY6D/Cb3zvF7cMZ2zxJL/kWy/6obgdjZ1xF0Z5oKL1krNuk0RY0fRTSG1qj8Qgko2+kAk72F
	3PbH2E6A==
X-Received: by 2002:a17:90a:e70c:b0:3ab:4f1:4f7e with SMTP id 98e67ed59e1d1-3b41c92a182mr46035987a91.28.1796300601432;
        Thu, 03 Dec 2026 04:23:21 -0800 (PST)
X-Received: by 2002:a17:90a:e70c:b0:3ab:4f1:4f7e with SMTP id 98e67ed59e1d1-3b41c92a182mr46035947a91.28.1796300600922;
        Thu, 03 Dec 2026 04:23:20 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:23:20 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:27 +0530
Subject: [PATCH v3 6/6] soc: qcom: ice: Drop exported resume and suspend
 APIs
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-6-86f79ce468b5@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: GpybXJ9UGBNbVIEe2ayvws6HnUkvUaoD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX0uwfSWk7BfAj
 fC+eu1y+XqBMveSGhGYzJxK1SSy2CKR+wXjpND2hr8xLwyyIqUrN0rqb5dFu3cF7BnPvsoWz3U5
 K1c63WALGynAdcyxwGcipiEFnWeOvng=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b115f3a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=bm7uJUhLXrpyL1Jry5kA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX74jO/6WmgQlZ
 qFjoyhCQKKF9Co+kwMqzkmxtWrV9v3nTMyYSI5KqpZCZjofhwYt/HjQ6GA89v44hvfYRqWhYgjW
 BvMewhjLDCn5+JzgEAlXQM/Cqst5mS6g2HRz3v2E8DYCAChWpEOpcx3Q2UXju7ddPnNUtLmzPRB
 NV/Mh0R1slim5AqcEq/EXeeMnNG8WxBWHjiyP9p+ir5+w4k5gNyQUB7z7pQugbqL0wyLPR8G4pr
 PW+n2Q3H+9jC7Z8JDr5ZbuUFm1DOFztvDIeje3IksW9ZMktYKp2XTmpqOSH6bIZ2/7uL7OO/XXq
 WVX1Xe8A1pEw9Geq9OJmhjTGKoiuQ+WdlqcBBLBmDMckVl5F2R/tPDmKGWtLG/i5J+9dR4egDqn
 Qtguib5QW80AIGvSE6rbEO4DnBLWFbqOwc0XPvK3P583V1oktxefJFyf/Hc//0ynuXh5AVFcfzl
 K8oi5Kj+zi2a1ibT44A==
X-Proofpoint-GUID: GpybXJ9UGBNbVIEe2ayvws6HnUkvUaoD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

Now that storage consumers rely on runtime PM device links for ICE power
management, qcom_ice_resume() and qcom_ice_suspend() no longer need to
be exported.

Fold their implementation into the ICE runtime PM callbacks and remove
the public declarations.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 19 +++++--------------
 include/soc/qcom/ice.h |  2 --
 2 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 1fe1f1bb21c9..6246bbf8968d 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -344,8 +344,9 @@ static void qcom_ice_disable_clocks(struct qcom_ice *ice)
 	clk_disable_unprepare(ice->core_clk);
 }
 
-int qcom_ice_resume(struct qcom_ice *ice)
+static int qcom_ice_runtime_resume(struct device *dev)
 {
+	struct qcom_ice *ice = dev_get_drvdata(dev);
 	int err;
 
 	err = qcom_ice_enable_clocks(ice);
@@ -363,26 +364,16 @@ int qcom_ice_resume(struct qcom_ice *ice)
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(qcom_ice_resume);
 
-int qcom_ice_suspend(struct qcom_ice *ice)
+static int qcom_ice_runtime_suspend(struct device *dev)
 {
+	struct qcom_ice *ice = dev_get_drvdata(dev);
+
 	ice->hwkm_init_complete = false;
 	qcom_ice_disable_clocks(ice);
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(qcom_ice_suspend);
-
-static int qcom_ice_runtime_resume(struct device *dev)
-{
-	return qcom_ice_resume(dev_get_drvdata(dev));
-}
-
-static int qcom_ice_runtime_suspend(struct device *dev)
-{
-	return qcom_ice_suspend(dev_get_drvdata(dev));
-}
 
 static unsigned int translate_hwkm_slot(struct qcom_ice *ice, unsigned int slot)
 {
diff --git a/include/soc/qcom/ice.h b/include/soc/qcom/ice.h
index 4bee553f0a59..b17f2df0b75c 100644
--- a/include/soc/qcom/ice.h
+++ b/include/soc/qcom/ice.h
@@ -12,8 +12,6 @@
 struct qcom_ice;
 
 int qcom_ice_enable(struct qcom_ice *ice);
-int qcom_ice_resume(struct qcom_ice *ice);
-int qcom_ice_suspend(struct qcom_ice *ice);
 int qcom_ice_program_key(struct qcom_ice *ice, unsigned int slot,
 			 const struct blk_crypto_key *blk_key);
 int qcom_ice_evict_key(struct qcom_ice *ice, int slot);

-- 
2.34.1


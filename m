Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018618;
	b=QJbnKyKpMQkv/q7+f1RvKnHLVOKNm+F1Ifb6sHA6jbWRSAEHkpWgsF16PMW9xad1oRX0
	 1YKk7uAjWEMAdiGm9HKkmjr2eMT5hPjTqWrjgWmEqatNxsJBnArshfXndvw9yjLNJlIVG
	 M1J6bTKJGOSUPKjjtelmTd+hTbFTQPFX2cI/Av8+qRZCnZr983W8Hwxm7r9iJnvH9DppW
	 5l6nI1J6F12hK8ZPSeSXd2NFyAdaJ/StE/aQXHsEYlpFqLKnpfw1CwCDqwowKUnYEBoLX
	 K/JVD7ijq9YAChxf4wqkbyEHozJ1yYU+TmTxrcWA+dfiXtvwd2totIsFR2Ftk6n1MGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ao2OlXsfdheUmYh/MyKdCv+v8Cnd3uwv8mlhMoKEqyU=;
	b=ZB/MF0Fc+DUanl6Smbu9xBmqTtCXfTAi69FxUoFw4aKvgwwGdSPmddgqA3Cr6RPKd/St
	 IF/b53xwbb6/C2oUS+GcqIMpEr32Y4vp3D5qPxnMvqszAhURvxiB1dOXWyB8l7fs3Ovtt
	 QIt78K3ZZtZhidPYk4nErCH4BcNcJjp27foEbVswjnfWvFZTHqMERN2Kk1Tr+9vhFbLgE
	 zp3AYNWnVnR9gyglvjXgJIGs2x6Mc4C2TIbecfLXTKFwncTCmKuwsOaC3TGrxXWXy1aSQ
	 NjRPAGoNMQ7JfVnNYTngwM90uVjSmaNeBwvi4qw2aidHSNPTWT2yons3/o6bHYs+BBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jGcorpbJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQ6lkb06;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BF9606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98BF9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jGcorpbJ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQ6lkb06
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GMQa2449007
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:03:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ao2OlXsfdheUmYh/MyKdCv+v8Cnd3uwv8ml
	hMoKEqyU=; b=jGcorpbJjfrVKsUrr32wXOIh+3mB4/8bvI5wXW5Ayudqg2CYA/S
	PV0zMpdDMuiRvsBAFQn3le7I56k7Meaj/Tr+2TnbYH1dQWzQQmQKCX2nagHwtoGk
	HEYb0OVo0Z9jI6tJwouGigyACMwO8A3UH11j9yYTzoYgJAjBI1QvcQbIw6ekgqt3
	jhb4iLgmilQb6sPdH0uMshZXoLXkoQqYPSuqt1Oki0NEU0HeYhVcNkQhoymmo3eC
	3ZVaHe5sdtv9L+EaNJ9OYnRk7XOo+XqoO3iEHwsGO8nsC6qTuKu4QjeokkP6pteP
	npjiEeyF6h+ycLLpOJ3BbP9r6m7JMeIIyEg==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpg558-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:03:36 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-448d51840c4so5868007fac.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796018616; x=1796623416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ao2OlXsfdheUmYh/MyKdCv+v8Cnd3uwv8mlhMoKEqyU=;
        b=bQ6lkb06ggEWTmcM0odJKauPgstaU4M4Ghb5A3s8gDkI0CBqo2XR1R9rcibx+Vg7st
         fGMqBuelLEsRu89e9KWpnDI+0fU9RJf6KTBxKFEY2WNSLOhtvy17CKNb8r/jGYS+pSPZ
         1u/edVptpnqT6eFH/KKnpjuoR6YBhKvJiDfAfTciNUno1TsB/meTkH5De3kTq7JCOD72
         lCJLWq0D9S8QoDh+DSJOXeFQc/RzvAmCRozLsoN0NlM7OXR9rQg7/ci+TCWALGzwbe5J
         Ubua5CO+YwED/kkySQIolnE5d24rKr45anl1PN6dMmFqrLvC2Rme5sEHrVdy/Fw6FASO
         cGSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018616; x=1796623416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ao2OlXsfdheUmYh/MyKdCv+v8Cnd3uwv8mlhMoKEqyU=;
        b=z6znIUhMtNZRFhOtcx/twQUWIuhP60kV1cHy5qx1vROgDAgDlJ77yW2YevAaDINOUS
         wVHHacZyt6K3vxDBOqjaNuE6NYdP9XBi3pKEYLN3ujDsYHag++2SknR4ldyJJscGyYOH
         NsC89YDxft1KUVTNG95mAVguDqMoW4+6gWo7ScImln3q9O0chqZHj7QPT6w9pAQEpcCi
         njWaFqXPJ+XH9e+qQou9X/FjHlcJK2lLpRS72QngcuQHij/CosXg0VCXRTfwBG7ELT4G
         v495MWHRegTEKBz7rHgd+J4l+xzYgxWa+cgn/i1K1RJRGZpboD8RYdvYk0tMAG/47rDK
         79DA==
X-Forwarded-Encrypted: i=1; AL+hErGGCBVt5K1Mw/dLKqhWaovfvud6skHg76iBVVtMPaS+DXn6q+O5mFMhvI9RccV7Och5SnOBaGZQLx39BaZV@vger.kernel.org
X-Gm-Message-State: APuU4Z/scmq3JjlTr8HfweS3ZktIR7cX1MfLfU5sE8ifLCAAjlImutxE
	UEEYAyEpEzUkFKkfdRPd7+oOiES2GGOCO0n/puluwyZINdGXj6cAhgkxRKvvaQoy9gqm+9zG3UQ
	PxAqAp0ABitj/oaf5lzdocNBoK1H6+NO7cKg/+7mOkpwxe4hS6q2GpKZPz2YUy0MXEX2w
X-Gm-Gg: AZFdTZc9/GmWrN3TbwyB46pe+B2r+I7oiNOmuqkpHFfa/xo9GPcZCyq0bDrFS9XcmUr
	SEkyNaGgdfNqAIQaHP1adUKz+MlDtbtBR3YPS2jKviBBkR6gNQzc0ubc72yCHfjaJqzFbJPZ6rK
	Rypqi9B+ix5jobl5ztR6ySXbVrwQYZpI8CbwD8x+0sMKk5SahlLO5R6Fcyj2pReJzJ1eJ3Mv21T
	/QOcyQyV874B8B9zQVyQm5h++Gx6568XOPCkvkzuKBRw2KIe4ueV4FPbHfBUZ6Y+tcyB2VBKbMd
	cMwYgytZC7uxCbqckn+aTlyPQi3sRSDbGxEx6xkYnIQJn4G1AHT1UQqIkyXjKssI5sWUMQgEY6e
	N91H5OJt8gnmUgl1Zv0hXbYv6weKLAeazflxKusk1ZXTn5JCt+DYzObe3pa4bGdagkdgjNKEiAR
	vbw8ktyzPd8R5JgjHwjdLJcFaxHK0bkffzfmyK
X-Received: by 2002:a05:6871:5226:b0:48f:e0f6:c46a with SMTP id 586e51a60fabf-4bc85403decmr31153531fac.56.1796018615638;
        Sun, 29 Nov 2026 22:03:35 -0800 (PST)
X-Received: by 2002:a05:6871:5226:b0:48f:e0f6:c46a with SMTP id 586e51a60fabf-4bc85403decmr31153513fac.56.1796018615146;
        Sun, 29 Nov 2026 22:03:35 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc60497300sm29489986fac.11.2026.11.29.22.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:03:34 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, abelvesa@kernel.org
Cc: quic_clew@quicinc.com, quic_rmaina@quicinc.com, konradybcio@kernel.org,
        rajendra.nayak@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v2] remoteproc: qcom_q6v5_pas: Don't mask shutdown error with SMEM lock bust
Date: Sun, 29 Nov 2026 22:03:31 -0800
Message-Id: <20261130060331.534850-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-ORIG-GUID: Z9-stJtrlBfVJEIU_kc8IPNjShUfNsvD
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d11b8 cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=6raA3mogJySG5YeH4kkA:9 a=eBU8X_Hb5SQ8N-bgNfv4:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMyBTYWx0ZWRfXxwucvsHYyqtH
 HtZisJMfS5Twn4arcs6/sX5l3sTdulzGLVraCDBIzNjCQ88jmg392VrGgJwyJuuRs65JyE0ZbxV
 3cM4lEqDSq/7D857F/vzQiqw6xqf2yg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMyBTYWx0ZWRfXwrKGFO4sE3fb
 ZdAGcNQoRM1nMsoVJ+45HLhkrWJSko+84GhjmLa3GG+2wTE40YxpgVE5KoPC9nDDmpsZCE/KScr
 d3ToWnWMttuTcBwUj+9o/RJFC3zjql/g08LH0vi/2S8QMixFHDWYuUkmco8a33HlMgKHsrmCQNW
 jMv+Jgyq6Tn6o7J1LpkWLpMXxlL0ILc1tJFFjp/tksySqUjpc0SXpcZxTpb/WsIJalk+NT735Da
 fv2WY1lfUfIP4x3WqL+8ucmwFgwim0y2M8uZjtk2T+Vj0co1dvlb9LVSiWozYSeBewqzPB3wKRl
 PZ+Yuc6kbZlq/FlCPpqTa9cqCzmuF+2A5jg1vLKTaBLeq9w1ElFwfw3ChuStRou2Jgw/15gWP3o
 V8GNVEO0Vh3eFTN70y3NZR1dID64KZdukZNscLqohEhKArUvhD9M4f81z1KaV/LqycDmB5FX3uq
 oUbXrATdU7qek8GaMGQ==
X-Proofpoint-GUID: Z9-stJtrlBfVJEIU_kc8IPNjShUfNsvD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300023

In qcom_pas_stop(), the return value of
qcom_smem_bust_hwspin_lock_by_host() is assigned to ret, which discards
the result of qcom_pas_shutdown() (and of the DTB shutdown) collected
above. A failed shutdown is then reported as success whenever the lock
bust works, and the caller carries on as if the remote processor were
safely stopped.

Commit 9db31edf92dd ("remoteproc: qcom_q6v5_pas: Fix error masking in
qcom_pas_stop()") fixed the same problem for the DTB shutdown but missed
this one. Keep the first error and only report the lock bust result if
nothing failed before it.

Fixes: 568b13b65078 ("remoteproc: qcom_q6v5_pas: Add hwspinlock bust on stop")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Changes in v2:
- Drop the Assisted-by tag, it was removed from the documentation (Konrad)
- Link to v1: https://lore.kernel.org/all/20261127092656.2064915-1-gopikrishna.garmidi@oss.qualcomm.com/

 drivers/remoteproc/qcom_q6v5_pas.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 232bf9b349cf..80740c1bdb1e 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -464,8 +464,13 @@ static int qcom_pas_stop(struct rproc *rproc)
 	if (handover)
 		qcom_pas_handover(&pas->q6v5);
 
-	if (pas->smem_host_id)
-		ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
+	if (pas->smem_host_id) {
+		int bust_ret;
+
+		bust_ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
+		if (!ret)
+			ret = bust_ret;
+	}
 
 	return ret;
 }
-- 
2.34.1


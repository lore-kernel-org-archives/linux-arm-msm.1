Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410853;
	b=gXsBY/7HEBjKTj44z/nBRrKHdalk9QJLMkutxyR0JORiWGZ+QSMsod9OI7NTnzgtO7je
	 AfNPQHJ7nYhVXucJqV63y/INCXcDvlKSIuJawJxJWVp1bg+kmnozoeaOVyIZo1LKsyPQI
	 nXFyKvH1XCVEdg3G6uL5X3kQGXQACjQLu9SJAYp75oT1y9LOOaTw7nNqnXQMGi6vUxI1s
	 G5TKdKZ8ZurqgtrqHKkaH3TjqRA//hFQTzDX1VPYpFDAAOGkxQ14GYeaaBVVhI5jnchDb
	 s0HjtYvRfon5h5EsYa9yjSiWmfUa0czOpiHVZ7ln0gv54lGjS0jz6MMk+gaFQ7xQyaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jU/wGLnagzGkxBSYSnskBXPmMrxGtZa/6DPQPH/5ecM=;
	b=CxqiGVOS/0OJtXtcOqK1sPI575wGlVppVwFlwrgLKxnZ4kCfs3xxwNIdHEfSEiZDP+Qa
	 ZaEUqnU9GSyeav2ajcePWgifBPX9vMvyDPvidJnDaPOkksDhX0RPoY8Y246w/xtRv33Ip
	 fByh4u9Sd4tPnAm6q9cfrmov1BXEsLWggU0yMNyjAtITrrPKnolONqSbLkWXwwCg9w1xG
	 UpiZ9z7zgmTLBSBSUsUYneWsewNoo60CjQaTodhnyHIDiwv1/2Z6+Pv8LoKKyCSBMZjn7
	 meKt/+twxdxpOLfWLHviP3VIwAmjViBbJF6u1PSdikFSaE/NHqCXhCvNPVCBDOYHpAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FD5ZRNm3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a4sfuvma;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CEB5606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CEB5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FD5ZRNm3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a4sfuvma
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BEZ82459252
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:47:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jU/wGLnagzGkxBSYSnskBX
	PmMrxGtZa/6DPQPH/5ecM=; b=FD5ZRNm3aJMbFwxT5k7z4zd+wHBINd10ElUZbd
	FmBnYl5PIn2rYwM96joJXdyFoocCxNzOvjy89m1Qs2+YR/Mjg0YfuZR7D9TUNRwA
	ggkdRTiPV+NBLHsaJtXaoFN0nELA5ISfSV1oIVXuHeHV/ZYyAR7OF8qNuFLdpuoV
	/1HOPwNvmStVYA/OZDfeDbWuw+JlptNLya4+LzP/qE87E03Xu+Z8cmxnjgtext3f
	RFYtBU/qc+Jp3IogHC4p3BdJmcoU7vOgHxpwWcCoU8Md5C0Lg4Mw1VQTfiIbilTe
	Y2BkGl1zRmvXDitYR8y9XD3BeDsLyagAsswzhxXDnZRDZkPw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8uvg3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:47:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e09c4d687so9021785a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797410851; x=1798015651; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jU/wGLnagzGkxBSYSnskBXPmMrxGtZa/6DPQPH/5ecM=;
        b=a4sfuvma1VT1mJ5EgHDVHYmZ4enJ83L0rMpFOEKBEuir9Kpk6mB/g/Zp/f0FWz8WTs
         NRzgcg6bh0MT1yGqn/PfY7mRNhd8F2ZvruG9pFbMz1wR9bgYt4nPVA+5MDnwqFxlqxLa
         rQy9yhtN/smRWE+HaDHgG1NkhhWyZI24PZPbMv+obE9uV45WPOz0uyakzpfcZccjTcNU
         BDpGs4JA9+kK//nELlFz+ql8m+VfMqui4lnwUWON2Sxg9h94Cj4iTMDWKkdtHg+9WhM/
         9MlfcErzknUS8bsiHu4CHi6lFKFkWXY9/FETE/FCn2CbN7bFgg9zcdm6iuzbfMY/KgId
         BQ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410851; x=1798015651;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jU/wGLnagzGkxBSYSnskBXPmMrxGtZa/6DPQPH/5ecM=;
        b=tPVBXre/ZBaEgF5cBSHYkh8RLSfsdPXhpbQ+pRyQMxUag6lSY2/eUcZVzZksQCPUZD
         x1uxLpRwe+c3NQhNFfREt4EQugXB+mUWU1v5CzkE2hvTgn68ml0TE/Gh37Rpnr18+xME
         segUxy86oQnXqzcp5Zo8RvRE/iFi4udy7k6LFDBHZRr5jbkhv8JAlDuQmzomSbcB7sPY
         ImeTmxdbKSEZN+myUjo2e31QRTI9elCmOg9g4nvTWgrx7gXjmd0YbqbC2qY8HCX22Ot1
         vZWEpbQOo2+ogh2ODHWbXEB7FGaECcvbzPfCicSkLOdFs033ea9JIMIGWMQgpoPriIke
         4Tlw==
X-Forwarded-Encrypted: i=1; AL+hErGrdZIFBECdikzBu+qQYghW+TNqmKFN/iYgn4H3gkLbhsv/i1wkNIel25n0IrHYp5SbeOyDhtxSzTcVe8+B@vger.kernel.org
X-Gm-Message-State: AB4q+uH1N0ssh5NabUOlntrSbsaEzqGgr5bQCoGrXAt+p2TY7NahNDX/
	9SBqaQWus96/RZtB6O7b/GWsbL6pM/pRAyebkZAzK+AN+nISa0Q+LsxfymJN0esOZ+fyRIdsqNZ
	YPpWoryrwqrCfFFwHTqEZIjz5hysv63lyMuZ+umTh7SpAs/rpjEa8kjVlsClaLSAu+PfV
X-Gm-Gg: AZFdTZf2R0pFRUjrINZWouDxWbUuwySD+pDt0ef9WFAgmc9Cyb3PuwL/MTblSl7Lnuy
	5ixXgt4IVE1MVTU/pMbRbctPou3YktnNnBNBUXb1v+1XqAz2h+olQX7EOnyHIZI7wAImNg4EYsf
	6fLpA6aXIFvLbeNQKJ48Rr0ywj13A1VrxhlSLQgowxt2YTCd9qrn5Y+6LucwZM/Sj6aUkyRZvVN
	bYo/jnyvJWmw8K1tJizLqZmCsXfdBQ2gRX9/vskU8Yy54D4A1TePgYhNpWz7B6ko+oFh0+CGXp8
	QcNa4sYGTfo+v1Yv6K+FFeuWHxxhkWpueM15UpnGmOl/ZY/X8KLDemM7fAIPutKrR+kwOaJuWj6
	MvWuvYRzrUkZcTNdv0fAVqahQ44c1QSMz1Q86b+PBpU7I6lUkVaMJWw10t11kbqmuSpJc99Snwk
	CkZUbG6S55zDPvvDB+/aWhUk3J2/NNyzg42Cu7WFeku3lrEUetSUsL/g==
X-Received: by 2002:a05:620a:410e:b0:949:44d2:3275 with SMTP id af79cd13be357-94d7fa70134mr255126485a.21.1797410851249;
        Wed, 16 Dec 2026 00:47:31 -0800 (PST)
X-Received: by 2002:a05:620a:410e:b0:949:44d2:3275 with SMTP id af79cd13be357-94d7fa70134mr255123385a.21.1797410850740;
        Wed, 16 Dec 2026 00:47:30 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63e1fsm135366385a.9.2026.12.16.00.47.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:47:29 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:47:10 +0800
Subject: [PATCH] media: qcom: camss: Do not use legacy CSIPHY mode without
 hw_ops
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
Message-Id: <20261216-tpg-fix-v1-1-d0b028d7b839@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAA1QImsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3ZKCdN20zArdJEMLM8vExMS0JCNTJaDqgqJUoDDYpOjY2loAkx1
 MslkAAAA=
X-Change-ID: 20261216-tpg-fix-b1869aaafb25
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410847; l=1466;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=ZwgJBJsDevpu0LviLUOiVbsulQRQHvE3xbDFSYvlStc=;
 b=UtXm8D+uZ74qfdd42u9FkiCk65gEdknMRV2Ie8iTpEWlVcLPUSZxOAiax2hDLZ3bQsUrfrKsA
 1yn/DHcR1hxAYUAa8P+srC0NkdblgIyGFFoiDhXF3AQXc/88RKL2Cl1
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b225023 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=QJLVD1wHvyW3rMBbdoAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: Zk8Pq8ReUOnN5sVEcq9vM0PKuCbJXlA8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNCBTYWx0ZWRfX8nxzoNiGTBM4
 lQQXnLuOf1h2cPuqkkvC/DPO/pq5c+2DKNEqSnI3a/XTuGqv43mUYyq0G9k/MU3g4uBd8i5mRKX
 Nr1Sv3fgqCYNYP7RZKeqXuveoqQlfkQ=
X-Proofpoint-ORIG-GUID: Zk8Pq8ReUOnN5sVEcq9vM0PKuCbJXlA8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNCBTYWx0ZWRfX3V4zQjHmTnBo
 XS6IZX6S4nvmUb2TEfICuFCUzYKlCRHEuP2Q3Kmrv5gwKPbosv3zxA0cpvl/lzQyTO8efEzjEZG
 FWqps1TgEqqhPYpOO4JXuwLxCefIG/YuxK1AJITuWaDhNHsgB3QY/efAYlI5C9kdnZXywuha3dR
 EF1ScmZLxDndCsfm8TKsqzaQq7WZWSFe5YiYdDtwIv6Y+SWPEmKeGrwGxmVtousZKNjCt3u/Twm
 A0/SmSHoQqxxjg3FG1EHeEd6bps38QAXSLJjGwCsyMZ1nzqfJUO/Z9nOBq1EkVy9xYoMGS6bhs2
 +x7ntEmpTEfhECCEcvbbeu+p3nOI0kfJTks3fF4Ugo7hexOzy9a2hR9SqcesQKGSabcb8+gq7ec
 9dHQCO2PMgqW2sE0Uam21zf6B8BDMYpXbVFtPlWjJ0Jq+lLufDc6ArN5JSiTMSxsK+6UJ4nrR+/
 FdvQVwuCSwOHS4g6k3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160034

When no endpoint is found, e.g. when only the TPG is used,
camss_detect_legacy_phy() selects the legacy CSIPHY mode whenever
CSIPHY resources are provided. On platforms whose CSIPHY resources
have no legacy hw_ops, msm_csiphy_subdev_init_legacy() then
dereferences the NULL hw_ops.

Only allow the legacy mode when the CSIPHY resources provide hw_ops.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 189f4bada15a0c0ae49ce2b39b10268369e1c824..e767be52d5057dcb66684586439d6faddaa72fa0 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -5369,8 +5369,9 @@ static void camss_detect_legacy_phy(struct camss *camss)
 	struct device_node *remote;
 	struct device_node *ep;
 
-	/* Legacy CSIPHY description implies the provided CSIPHY resources */
-	camss->legacy_phy = !!camss->res->csiphy_res;
+	/* Legacy CSIPHY mode needs CSIPHY resources with hw_ops */
+	camss->legacy_phy = camss->res->csiphy_res &&
+			    camss->res->csiphy_res[0].csiphy.hw_ops;
 	if (!camss->legacy_phy)
 		goto done;
 

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-tpg-fix-b1869aaafb25

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>


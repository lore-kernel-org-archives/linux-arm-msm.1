Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477800;
	b=bnKWyRPGsYoOKcM2EgKPpNmLpGRTxGsSHUE+NURs0bykYM+1d9KtvdSvNQZqJP/Qsfo5
	 Zabxvnszj6whIsDs2MRfVRMd/+6Wyyk52stIowq0R5470jZfyV1hs/ojxC2kjUk3x/Sjt
	 5zcof05XfyeaqV+P1fGna8QKgzRtlvoZNlquVNF8c9XDnE2pxtfvuHiBurd4NR52Vw7SZ
	 I1/c9koUSRJFYiEyOjGKZMfgfNecnaccy4Ok4a8r4FIlAt+SvMTyvV4idhm4JluUflPg9
	 TntJ8m8aj3narCIaU0Ighastew+x+PGuuMkAJJF5IH2z92pOKsdfzL4WiOPF7X82+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fsHs+9LHeRJHGPS/j8Kt4QfW52s9mHCYtRNb9G7Yov8=;
	b=pzZLd4EQobyYJUnYIOkMSKJATDHYqcDfIC+ZngHbq5nJhAKRsCUlm+N8L0Ilhg3YYN3s
	 vaDckewqUTsNtDz/KT3keDZnxOstxH6IMLNY4fsNgy/sIMDd8cjCU2Y1kv3Cf5b/j54OC
	 lAbPVAHsL2U20p+VB87V4TIr7+KonvWym3khHjw/IR4SbkUTXRX/fwcx2lcNg8YE9EavO
	 N010ib6E+ztPNAsjN1MGbzev2OHSztc8ywO4mFGU6ab/cxF0Yy4Ybu9aJXuKwzd//eR6S
	 aGFz6+IiOTgdc7LyPqtFeMIYlRt+u+0YWb2OLZy0Gn5UO/r4/NeHzyK2Wk1YpplcaJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NQ8Z/7r8";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCr4CSdZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E5D606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NQ8Z/7r8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCr4CSdZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuJgA392215
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:23:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fsHs+9LHeRJHGPS/j8Kt4Q
	fW52s9mHCYtRNb9G7Yov8=; b=NQ8Z/7r89ZrObFPzeltakR6piZajRbGFdDZN3/
	0Jc4NnzIyETmTKhj20D7E+yCuCjTVvFZes6B4WgWzGh1XGfmR0MsLwzFCsacq0xz
	9tqCke8Z64o6qHjI/hEpJ7i+lp5App6R1LLZB4uaIW44ioT8c5FJH5AH8T4HnzJY
	Ol/kTZhu2YX2fbjhUvtGcxS5U2SsD/nxexzxi1l1yLA4hmNvvY/SyyuzW1C4Stsm
	q2yMtSnIVil1MWWCDVlh9qxKkMGDR4hjbD2jiZRoewdTMLNrzwzJ+FniWYOGEDeC
	5CX/eIxbgN+kwN2gNsZ4F7dXvLLC8WoR2xA/zEwkNcRBz+uQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46m6j1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:23:18 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37d7so77510985a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477797; x=1798082597; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fsHs+9LHeRJHGPS/j8Kt4QfW52s9mHCYtRNb9G7Yov8=;
        b=GCr4CSdZumkYyK+hAdNjGeCntoQHfGgdqMQftPSQaL5UD/J1ao3sl+9PMSZrXnVmvK
         N+3QLBdOb+SdOHkmP6lCR+wlgDeeAMgg8gFbQKsLqjR6fwypFu0mrpkoaTgC3fZtzJV2
         ej+57kb8VtabZz7ttV2RiADPzZvK8BPt1bvdOgeytidzH4PiihH3ryod+mAonQRhLa3m
         nHztFft0t319gGIUDYbI6h84S8p4H6Y0ecKYdAUJEihH9YnZ8gYMYZFXPsIbWXZfczkh
         S0jP06NNnZKUBPyaGKsM3LKWh5vkvUVMZMlSaLetGCi8ndtbqv+QoxKKN77ZEI5ufhjA
         zF6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477797; x=1798082597;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fsHs+9LHeRJHGPS/j8Kt4QfW52s9mHCYtRNb9G7Yov8=;
        b=fXG6j8Mlan546eACFjiFMEf/ZghF4ubm5tj5c3BBceCe87ascKJPEElN6WZ44YC0Aw
         Z5yQ3moEyUPOp/5E8lBgoz/nfOhH1j2nTgORqL+aRJMP32CBk4mqjjG/PADD7Wd+tI3L
         3AO4lLLx4qusZYb0/1s0BaIZ91EMC4UQcwdKf1Ts0H7U8Ep28jF/Vz3k4eBeGTqAWreJ
         iBG4/u0IBjoqf1bODgnL6+IiU8JAy/l2nmelqsbEfTc0puC6gZRiRFk+MajgjDWAv+mk
         /+zzkZeZBgPLxztQA+QvE4V15U7KfyteikI1S90pUpOKmVyLnDnfWO5FGvPnxeFCWoCN
         Covw==
X-Forwarded-Encrypted: i=1; AL+hErFJkPFAZi34rKSvuQGKV9xXaFj/VZDdwRwcnrSf0tnQLla3VZxphNGiNLESucLgzhnDrQTfWMcNbj46t9Cf@vger.kernel.org
X-Gm-Message-State: AB4q+uFliechGSDH67duSn5joT6aYtAr45UpA17cJtc1QLJuDexFENkO
	sDoqN1gAU1sS6SfRkl+fcwJ4kiFBcUWlgEfHH+W7qB4cPQZw/xWt6P4BpftnzFF3XMQ4njutYcR
	yCBS77GyM9zNE5cY9tBAaBE3QIuEJuJWjcOc9J/C/Zsa4q+RUqtONVANjFGL1nUIMPo0Ry0OwmN
	5+
X-Gm-Gg: AZFdTZfvEoh8aZMa6ZIAo7yyMBYz1nFpQf7+kEGmnL6631njmhCRHl7WsC4rJd2nyr6
	lMEIgA6YjdJxWEBkqA5xNHIlBz/DJRHE62oWB2ZUyiGgzhuzWHa057HqsMqEdAcMEUpptJnKx6Z
	5+U+rkFYJmAh8H19b1v6h8RBvWdosiURgFnLYNDCgM2oLdrVGakWFPCgmvNXqtys9Zwkgp7uFmX
	2M69KKgBrZr/v1800x/C0jmaBVSpcfurdo6LeesO3YPRE0dx9f9HpQ6su3kRoe5+W9YAAfPSaqk
	Q1sowEjPoZaVqhDeIuTIeJUQda99Z5akNAV5vDLzRgO7SconijYDzACvaNSVVl4Kg24+dRY1akN
	2F100uS+YcWGJfaQMo0XGJrYLy3C9b+w7EHIHXcZiASU8oM5TupXDx1Ub9TL9lCfRWvKT6Q+Y94
	81kPrZzxuhGITWJR2PyE67ZA7g3DPiuHGkfOEaANYDKV4ySdZMPy3r6FB3nOF9qLBMGnbFVmsr
X-Received: by 2002:a05:620a:c44:b0:94c:8557:21cb with SMTP id af79cd13be357-94f129af585mr62937185a.56.1797477797080;
        Wed, 16 Dec 2026 19:23:17 -0800 (PST)
X-Received: by 2002:a05:620a:c44:b0:94c:8557:21cb with SMTP id af79cd13be357-94f129af585mr62934685a.56.1797477796621;
        Wed, 16 Dec 2026 19:23:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1544785e87.27.2026.12.16.19.23.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:23:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 05:23:12 +0200
Subject: [PATCH] soc: qcom: rpmh-rsc: trace the data returned by read
 requests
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
Message-Id: <20261217-fix-rpmh-trace-v1-1-b112676fdf08@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJ9VI2sC/yXM3QpAQBCG4VvRHJuyWyxuRQ5Ys4zy0yxScu8Wh
 09933uBJ2HyUEYXCB3seZkDVByBHZq5J+QuGHSiM6WVQccnyjoNuEljCdPU5SbvWl0YB+G0CoX
 FF6zq335vR7LbW4H7fgCR3tl9cgAAAA==
X-Change-ID: 20261217-fix-rpmh-trace-55f878db297f
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1269;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1ZDZvahEyrToYc0GljzPWW1EaFhDTaEg9WNQGxZ4Oyg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI1WgpEZk5iHXEa7PmRpaZioB21KnYtwQxDgb3
 7jJB8/xI4+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayNVoAAKCRCLPIo+Aiko
 1VeJB/9FIdDXCmaqLEMoVoBslaT2m8khp/DazciDZQ9eh1GTcaasn/b7ccTFLU+tXlxI/WWJpY8
 vlFuQZe1REcLo8/pdnvzhxkGyehrjoTwrStjT3sCZ2eO075xWrrQHoQs7fU7zWPDM6d+edMkJ93
 HtGXeb1dNav9A0U4U4IoKnavICaFWoui/aTWoyoryOQeSnLARPa3FnZ+DZy3O/aQHpJHwtjI04g
 Lv42wke9kk5t0/vvdhigMAZmXTH0r6Sxlr7q1UcUIdO+Ss7XtCNZWG57Z5Uvlc1il0w/XV5R9O+
 h+9BjIW4fwA/OytttOYNk1VqBwe7RBjfmAjsNcywiihki7fd
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b2355a6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=pVRPmt_vc9303EkR_sUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: Htf1sCkNSA5UPBRcEF1CwN-oM4jgPLaU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMyBTYWx0ZWRfXyRnZp1Qe1ocm
 PzuRKsFhTiVXqRtG43Cy/BXD/66SZMlFBO6XSLqJOIZZsy1BkpkXvkFyyxXU5tUJgrXvAuPYZXH
 ZH/ng+hvilcrahpmoFCqsSY34beSVKs=
X-Proofpoint-ORIG-GUID: Htf1sCkNSA5UPBRcEF1CwN-oM4jgPLaU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMyBTYWx0ZWRfXz/NpmRqJo6uK
 rb+QsX+o1rHBYqcHw5Qy4c0jrX90eK/ogW3KPbG0VTZ+LnzuXxrVguCBT5/APGIP4TPcNlH3dIC
 0aihW/blIwL9o+FvBgr8ulCHevxdEbAJq+INmjS5+rJ1McMYNHASNNWTKK6eqov9SlMAiE2k+Ns
 /6OfFHHXObRgJUhJGh8fbGfV3sUhqwo5BC5nHXaxUbLXENTaXFMCbJ7poSLl30ZzMxS3pJUjsLE
 OWcO4yKXJh9el6c3VOF5TJyQBZ7ICmKEhAW05pLxb0TYsXbV6s0xAi4pHgqiK5WNHaZQcO3+cUv
 RfPufEVWNc0PczTO1nZhuhg4Ebv5EUVwQaC46x/+b34lWUkbCaDb9zXlM9Ya9OtBBhB5wrROgCK
 39Kw11ElWIiGdXv3WXFt9xNtKtcpJq41hFXxAo0E8q3oxTKIozhfJnth3LHvLkfqpoP+3mDEk0v
 XhVxgujfc9DnhJIyJ+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170013

The rpmh_tx_done event is emitted before the response is copied from
the TCS. For a read request it reports the data field of the request,
which is always zero, rather than the value returned by the hardware.

Read the response before emitting the event.

Fixes: edbafe65eef2 ("soc: qcom: rpmh: Add support to read back resource settings")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/rpmh-rsc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/rpmh-rsc.c b/drivers/soc/qcom/rpmh-rsc.c
index 02b74c510c3f..1440a2aab6ba 100644
--- a/drivers/soc/qcom/rpmh-rsc.c
+++ b/drivers/soc/qcom/rpmh-rsc.c
@@ -453,13 +453,13 @@ static irqreturn_t tcs_tx_done(int irq, void *p)
 		if (WARN_ON(!req))
 			goto skip;
 
-		trace_rpmh_tx_done(drv, i, req);
-
 		if (req->is_read) {
 			reg = drv->regs[RSC_DRV_CMD_RESP_DATA];
 			req->cmds[0].data = read_tcs_reg(drv, reg, i);
 		}
 
+		trace_rpmh_tx_done(drv, i, req);
+
 		/* Clear AMC trigger & enable modes and
 		 * disable interrupt for this TCS
 		 */

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-fix-rpmh-trace-55f878db297f

Best regards,
--  
With best wishes
Dmitry


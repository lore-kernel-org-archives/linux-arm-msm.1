Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328443;
	b=4RO4VUkDYxO8IbkWAERDbwbO4juqM/wOGV/RhLCR72vIMOxDfHpNAkaGqiq1TozwIZll
	 to+eHLDftap5yCSGZCIaqsjet7079ynLwr44qGvmrdV12gBP/NUUNZwqvy6byYOnS2i3Z
	 2pytxp5+oSOYKxDfcXROmJjV4WZGqXKAEwCJidtz8+oyS5QxysJFOiCnVC/Cy1MOpIbXB
	 +VMzQWWo7KZEazyqWZFaQtxHs1DC8EWZeKa6sjsrbQc+ETDns3LqRixh9Ae3jeTcYcsJ6
	 nnwCCpFlzNCfEGmNVyKxyRIac/yJDGVg3301QZi+dWf1fSxflyuRstjYF/Qw8usJSYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bpIoNnORGl+bHshv0WutSos9vSmWwonGpMODihZ/wvA=;
	b=Y5+OMM38eT7fo/nWv/JquSUU2IlqaF+5uoGmraWVTGJBnyHSvDhw9Q+pCAVw+dzVR6YY
	 08GqDG+IvEdR0RdDmSKwDUSmf1rx8cdmALzFfunjBdwd9rbn4QFaf0u/rpoDTUPbuogkD
	 +bXf0cSA5eRJ5p3t05F+/9L2YfPtgBv/O7u1Swphn3lco4WaVpT1Y3BMv0fNDpBwD+8lb
	 kUthrF9+nxwjaTWzTEkEwpkEUEwrDltkY9txFxi31i+4jOfoI+9K90u1AGVDk4Q6JWckF
	 mq1CJg+dFukbQnV3cjLBc0gLdPlQ7nw5Avu7Hr58Zzjpcwne2tRXtsdQlj5P4wn2Yeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dPmPXbac;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TK+f6b4i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C05A606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C05A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dPmPXbac;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TK+f6b4i
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8kT5K4125708
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:54:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bpIoNnORGl+bHshv0WutSo
	s9vSmWwonGpMODihZ/wvA=; b=dPmPXbacq+Yy6SaX4qHb7B0mY5mofdgrgKo9f0
	oYpfpZ4YQbp2ap3Y+HrjMTVK/+Wi7fouruIGb5jGkkvJFv3hkGgD5CJFj1dErdAu
	kFmDrVAfklwal+V8IvwBfe0NNIsGCsRu5B+CbEhsqT8zY+9IgZEKcaP+MbtvTvIT
	+NW6vWtH/zOcmNC8HqA3AZLFKTFvvqtaye6cF4EFGlbt2G9BQHiaY3PDLdK5JTLH
	53KpaIQZPGgARK1YpSmhtq5NlMHsMlUbDB7aLoQI3r1WKiXtgLRsSYBb6Seo8/gE
	qjifyHiKtrU6HtDANQ6jJKYCG9oeE94mgf5TduPIVmQp0MCA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf223s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:54:02 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so105007585a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328441; x=1797933241; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bpIoNnORGl+bHshv0WutSos9vSmWwonGpMODihZ/wvA=;
        b=TK+f6b4iRD5WzQrWnf0QIWYWpbvVZA7g/EdmtphvMTlbj9xBJoQ4IDdaZVII9aX3RR
         UIB9W9rlchGOImKmKJCg7a3TD/gjmYZKrrYcgq1ON+2jm/w/b6wduyaQtKNtdhlZjjZu
         lrlGQEsIrBTtkJk+6aRZbMG4RoYypMjXFo32PjfxBtwFhtQvr9VvAM7J2rSwLWHKj4J9
         HFoWuX8a/hCcQEGjg1gpVcGXjWbSu9lTyfQnhY/4oWY0vOOZEzY8tPw/BrTAmTkiTumm
         mXpcnMQFYO8IXMpcftpFvXdL43M4kECoIvvyRpE61V4IHrUPm4qeD41fb7MBPEPwlE7q
         Ra/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328441; x=1797933241;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bpIoNnORGl+bHshv0WutSos9vSmWwonGpMODihZ/wvA=;
        b=k65w7l8R0R0+kYWvkucuTpDvKZD37TY04K4ZzQ6n3Z4cmElO4VJ2fjEiivhtjgIRPU
         rRVB3q12O7Oic4MJTNogatOpv+sT1EmKRjwC+XsLhlQvtgDSgOtScpPPvcmCYy6LoI2A
         VKx9cffULlM8pcGoOg0s7VKnusGY/9sELOW6md0gZifS9ZCXIwO4gOv7CSU4JAdzNVo2
         XCu5DhSziaW03QC1PdSHvS5ATc+80EAzjLFqpN9dxdFX1DP3ZUmTOSE23iZvT38VXuZ+
         jL9g3FGOCaS3fN12ALeKkTYBECAXyxRYogYmPzsWK1j4RS5yeDG1JQ/diHwT74ARJeT/
         ECCg==
X-Forwarded-Encrypted: i=1; AL+hErGeMmcba7VW4P+jYpSNzoo3A6JURuaz0O00tXQVirf0vzmHwKG68P+aIFb35aR+uJNCx5kB5UBnqFaBtGXO@vger.kernel.org
X-Gm-Message-State: APuU4Z89wrZmVbwQQK8pJ7n+WYCdyn9/gLm3qxXcxyGSLxlxBGo9L1SB
	1Se/na0ImLHVCihuGeBUSfqVQRB6xN+hBPi28yPdUEjjvLvJSxUKpWIMy/tHDn8Au5238Drouzj
	TNbK+bSRz5n4EX3/oh+vu2BVyx8aUYjt84eZurc3zG1yhZMqlsdQsZYLbyTBvBZXvsFZk
X-Gm-Gg: AZFdTZdRJ/4k81ht4LTbNXxBzhohn+N7SA+keeY7v7UOBUBmpJqPD2mGCVtrzXpBV8Q
	Nd++x62xENbmP0qY5AYjb0gMQnnLMmvfGBK+esdA1JamsIjUPwvY0JqLDh7/M460MgEXpD/Ry1t
	LeD2pZ4pSULa0gO+ecJfDwaiPnfgC4vRnUifUj/ywXcqYg/X7FD9HcYMgDvhYD5WtcNbaVdB4db
	L9YiNYCz3U32gZe3Yp5F5wH2iSZ7S2UNAHVpE1yq3WT/QFIrtkfuQxU+7AfF9bZBglA+lYzsTkX
	Z7zGroapBv5bei8GJQwnQY2wLGVhZK0Cm7y5boFCgBxCt75mQlt0OPTtYn5ZEQTK+OQ5qVpU6m7
	UKU/9nssiDhdaEcJEXAD4JM0ii8v3fUqE8/QxIgPY2umI5I5EBUh1+FKEVqlidg+HbsMtB5aLPX
	Clj8RFZLD0TKa6BrqIeYbdJIUfmoZ3ZSWI4k8CM3vElqWBvm/hpiqrcvVSwbOiC5siw5q0tj281
	w==
X-Received: by 2002:a05:622a:17c4:b0:560:26b2:8705 with SMTP id d75a77b69052e-5602ff8e32bmr29530271cf.75.1797328441018;
        Tue, 15 Dec 2026 01:54:01 -0800 (PST)
X-Received: by 2002:a05:622a:17c4:b0:560:26b2:8705 with SMTP id d75a77b69052e-5602ff8e32bmr29528841cf.75.1797328436839;
        Tue, 15 Dec 2026 01:53:56 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29591fsm2596909f8f.54.2026.12.15.01.53.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:53:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:53:52 +0100
Subject: [PATCH] soc: qcom: pd-mapper: add missing CDSP domains for Nord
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
Message-Id: <20261215-nord-pd-mapper-cdsp-v1-1-c2cb25ff65b1@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAC8OIWsC/x3MQQqDQAxA0atI1gbMUC31KsWFTaLNomPIQBHEu
 zu4fIv/DygapgXG5oDQvxXbcgW1DfB3zquiSTWkLg2UqMe8haAL/mZ3DWQpjq/+I8Tdg5ifUEs
 PXWy/r+/pPC9C6ez/ZQAAAA==
X-Change-ID: 20261215-nord-pd-mapper-cdsp-95bd1c041cc7
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1794;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=jJrx9X0auPkH8ZBcNTdjLQCjaTPx4lvBeIEkY3UlBUk=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIQ4znQPQkS7TF1T5HolWuRq+d14MGuGySPonC
 ei/kKCChR2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayEOMwAKCRAFnS7L/zaE
 w73iD/9RiIFqAveAF+qYlF/Tkd7argvhsO/1FVI+j791ifRItoGZrT/U/ge07JBF+ZXgc/UugCE
 iFVPJBfy7VmPCZB5cwZAPHUeTdFyf3ZdoA/GBqYCLCCa0/OsQnvO0r1Iv43Iew+1NXo8u7PPFXk
 bgBFV8TE03hGPXaAfu6TzpvVm8IZ+4VX/YPRwsXR3Dsqv5G2yje22D8cYfb7AyDOOc52ykYF5J9
 ECU06CwfIG6KskWX8jtPgXgtuwmwubyKuBWD3TCaopdoZOhOSpPXEKA1NpbsO6gOK86vcE0T8PY
 o1W5Vu7d8d8cr0QrHAG/QS1SipiWPNH2eLRu0J645jFy8ZBwnleNyPYDw3kcAI22eO3QZHGKg/i
 Q6klXD3qblJl+mgnOxXzU3Dnmmz8HqHBAuVkrB4TdOpf/RRxg2kT154WNXCzdXs1jKmqEF231CZ
 ouHkVkk8NjATgZJGf1DD9kXyE27JVO35HmngGpB54B7Foz3GmEREYvM2nGL70VGlhvFZ+HsdHjN
 nH6BQpj4aZHOTKtugGx8CgVUEu3jljWchZXgTZw2YZ7J9Zz2S92SrhP62hhKWPmPztRTN1Qpbcj
 ISsPCezHs620Dk65lbfOyPAFSehCTuwTpR4IaMNI8rj09EORSzoiY+gfbjWrAU7OExt/QD5+CUI
 9I8rEBD48fjZ3Vw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b210e3a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Qt1ViucQJIWOs8EAJyQA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: YVQiREMQnunotfxpjxEcCOMJdykECILU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX26/llafpJ/Jd
 36kznuJgJwQaR4ZzbPhnRvKwpkCRmoSBVHnf0saxy0LlYgrEjpj0LEykRWoXNwlsdUjFEq/ca8g
 mla7vt4W+u2MxelmTqFOek8VuEYpafmmkRiikgyDV07RYS3nuAjsCl4ieSEj0LrwemqGqouFzfs
 itTBBSxie9yi6J5tcBQdlDln0sV743j05IZNgBgfAe8S/Z0qTPd0b35GXdCVetpj7kbCRwG4Y/W
 4+P+QBwkMkwSKbW8qLUyPxxgpCMqRxPhcVGDYdxuT4YKE0Iy4QfgqBFmSESvjtFf+v8yZK4qFm2
 3M8vA0b/6168OLodTSZauxe7MRETj5P2RtO8Rk+RAcFh7lVMsO0SvwfIeqS/1ztwPtnppJFx3IA
 um9fNMHvQ+jt/EdasMBTH1Z2y7pi1fyFXxl22SgL7FvFyn6SDcB4vbN9+62IdPFOwMDnf8c9Ghu
 8hFxM33mNUXuTivbIzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX6gd2PPaiLQdH
 UvHe/56gyNEB3I7yJfdFrTsDEtAvw+4impiiJEfEBHYmqgDf/Noz4yl05bQ0LgYcaOjb+GW2MP4
 aFZHrFLQq0Dl2tusAtQ70iUX+D2JdYc=
X-Proofpoint-ORIG-GUID: YVQiREMQnunotfxpjxEcCOMJdykECILU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150039

Each of the four CDSPs on Nord runs in its own protection domain but only
the first one is listed for Nord, so the locator doesn't report the
domains of CDSP1, CDSP2 and CDSP3. Add them.

Reported-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Closes: https://lore.kernel.org/all/a8336671-696f-40af-99e7-7dc188ddb09d@oss.qualcomm.com/
Fixes: 6efbc32fc895 ("soc: qcom: pd-mapper: Add support for Nord")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 9e2e7c8cf943516c13cee50202488629c06dc536..3c962857a248bc118bf4136ee85a251c18064f9e 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -328,6 +328,18 @@ static const struct qcom_pdm_domain_data cdsp1_root_pd = {
 	.services = { NULL },
 };
 
+static const struct qcom_pdm_domain_data cdsp2_root_pd = {
+	.domain = "msm/cdsp2/root_pd",
+	.instance_id = 126,
+	.services = { NULL },
+};
+
+static const struct qcom_pdm_domain_data cdsp3_root_pd = {
+	.domain = "msm/cdsp3/root_pd",
+	.instance_id = 127,
+	.services = { NULL },
+};
+
 static const struct qcom_pdm_domain_data gpdsp_root_pd = {
 	.domain = "msm/gpdsp/root_pd",
 	.instance_id = 192,
@@ -432,6 +444,9 @@ static const struct qcom_pdm_domain_data *nord_domains[] = {
 	&adsp1_root_pd,
 	&adsp2_root_pd,
 	&cdsp_root_pd,
+	&cdsp1_root_pd,
+	&cdsp2_root_pd,
+	&cdsp3_root_pd,
 	NULL,
 };
 

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-nord-pd-mapper-cdsp-95bd1c041cc7

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


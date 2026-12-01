Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108529;
	b=05RtrcaKByNyijmochStfqsJtPmAiI/odjsj8bZOhK4lCmnu6wzRe+ySfQMcdgrtfrvI
	 QK1cvLW+Q5RTPBsZ0jrb92vfC0qA5P6CRYsTFLDkeCAopGm7ifZsFpCFzhvsiJ6DhWDjw
	 qOLIoUY0CexMzZExq9TxfqkGR2Y/sNwQJ/mGFqEhIoFBmrj9eArRONw6TTY4L/dfZkjXq
	 +0ykhHTtLFtP9wX2pc+LepVaOvI1E1TDOVo16YyEf1KWwNLcIsV4NWrhXqwVNXeHe2Dhi
	 IIoq+uziz5EnvCyMwxeTygMSL4P1EQt36Xq/unc5PES5x11cDpy1MDOgkq+C0HE3iDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E5Dq0m8vUJjsEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=;
	b=NGXxOmLUUp07naf3opQxNY/KESCkve3Niz0mbfPCEkRjaxzfkalLyegn2ON1g128M+XV
	 l+L+zssev6WUjSMakE07KCAHbZyysQ+L2VRnEjpKoZgIxKtRG7eFA4j8WC1TWbp55M/hE
	 AMbEyKVDWHp1fuTp9mO/7fqpO3g2sYbAosJ8gHr3CG56QMtnbUKugOgHHin+MBXue7btO
	 yiyRkFYyyCehMGrB2WTywOt/748I04lAAgSf9J4yd2EVTX9ck3frvnXUNcCmMIB0/3NaA
	 u002hj3lQOc59mjLEs0ev84Nvnsy8BFy//vR9RbAuVYn9/29DAfvweiCBBySxXGOXPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiJDfrUj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P6dqPwLP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19C9606A334
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 07:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19C9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiJDfrUj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P6dqPwLP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LgPZ1947171
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 07:02:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=E5Dq0m8vUJj
	sEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=; b=BiJDfrUjQOXsr6iuguZU0tr3fMq
	KaNI7qMpE7le4ogsdleN3P5M47oEJv5cMZ9zJyiIGyoFMWIxc9n5q7foDqS4T00/
	jbXKrygjW2LtJOVsN5FaqAsbbdHN8JYIIZ3E+GLT/4BwIoy7t9u6CVmyP87M4XOB
	PVBBfmG5RuV62JryOkDhVoxBsvuu6Kq0MOGaaFrF/9sWoLqVLYU7m6Lg1F3ZPpbv
	dk5zNx755S1SLSAccMRqYMJXMgz/zujpm4FeGUaVOpcVNSaBX2MW3VXnHExk1bkG
	p8czL/sURWzeFndJTS4rvWskiNEXsfcIWI/WbrERh488EjpUUy0UFX58b6A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphu0gk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:02:07 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f05c68629cso82306965ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 23:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108526; x=1796713326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5Dq0m8vUJjsEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=;
        b=P6dqPwLP9rH27B0kZyfmGzVKyY2JS8tU/eSTilLRjKIWFiAZUcHFFrnSlLgduNUfFO
         798AYEl7Ck7Pby6EaM9ptFoFy9NVvbSClR9uKGSTs5NsU2wBq1nDFwmpS2nJB8xB4lZs
         0nKr1+pqx4ANTK4mNSNXmJc/dq10F6U++rfvNPc6IulfKyGE2KqTxiy0fBIkzy8afa0x
         QbjxqGWbF7zfWFjROPYt1T4cuE5CCOY5AhX8E9JTz9Du9m41qra56tLrVq5nWA4m43Ns
         0wUbU9DvdJWMEgK3Wjj5ot+P/U0UdJiwVOEzpg6LrP/Q8Fr0PGlJn4aMif+C31laWCWk
         8FVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108526; x=1796713326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5Dq0m8vUJjsEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=;
        b=PhMxIiOOU/5p5U5421/OlNzaSA23SUV4FJeVSPHIBBskWtuuTzWd6oLf2bhA9tThh+
         q8pQBDT7pgeFiRjlLvxkiIS6zUdYWnEi/BkrJju7Y4Dbcp5dgSDdtKldzEEkcebQp82r
         tcdJc+87yE3VknaJNqvjUUrQ3ot68vbR5AwJZeYdAYwHVeU3l0KIISHGmqRJ4XSRKKme
         8xB9Y8M2wMzDl5yqpOYyCiAk3xE8SoqG12jQY9huye2v+K93X7Q1tNSLStuZ5S+SlOgE
         R/X6hfmD/gUPae7pBGrAget1ikCxfNe76Kbdum861VGtFtDsO4hgtUqEWEyhgsFnxqUM
         167w==
X-Forwarded-Encrypted: i=1; AL+hErHLpsFpO8Dwbz3xk+88mBXXui7LzlpjFOrBL/F8tMTJ05+Ggsie6qdsP6gFySa9u2ce8HsK7Pk/51cLgM3k@vger.kernel.org
X-Gm-Message-State: APuU4Z+C+JuSsbE/aqOEQEkMYVMXr8/W0e0g+NDaZ4xwExHX87kwUCiK
	mA67gIW3i/r7ppnvhbCuFDpmGyjIcxhjZhgJpZEXot+H9Apy8iOysV9mzZovdRFD6tZDwzn8oJm
	asnWKH23zbHSymAQ7vg/X14BGqdGahDYMhBmQw1JqCuytOf1jBgBd797T9oXtv3Iwgx9w
X-Gm-Gg: AZFdTZfmLd3Rchkdg0nq6k5gq7PBsJBeVKN2F8WlV/mc2pHveKq5LEwbT1UKy4Iyw14
	nPBvSNpU0R5LwFYalmqjnfPu8IARV8h8ukxARTRkQRGpZwX8da/vg5EUAZIVSZjx6H1A9KtyCTz
	Pfl09rM04bYoTWavtc/yxkp8yYcbeYmvdXhzD/L+LoblrQuFrmsyA38BInON0iNvLM9XWSXcMmU
	oJF3D4lKlFdyMkPuOz2M9zewean9OL3NWSk3FKPfL8nL44EgHZuX/3WxtaLBBuIyqUrSabS25+0
	OqY4iSuNpEqbP9YHcOPMbbgjGxg7iwDcbmhU7FaxQmmI3ovkhyFfecEJkGM93FMR35qmjVYnqIY
	1yzhgv6Sy3G7k1yeyUuDQ5n4GGkGefx8XRDuwAae/NScPqaUvpcLU8ftsONybxwGWabMmu5PtVt
	1tnd5qQpx/+yTllpTMqrVhVI11QXJkwI1k
X-Received: by 2002:a17:902:eccf:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f03f176abamr392535415ad.19.1796108526530;
        Mon, 30 Nov 2026 23:02:06 -0800 (PST)
X-Received: by 2002:a17:902:eccf:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f03f176abamr392534945ad.19.1796108526040;
        Mon, 30 Nov 2026 23:02:06 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:05 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 1/8] dt-bindings: remoteproc: qcom,nord-pas: Add ADSP1/2 compatibles
Date: Tue,  1 Dec 2026 15:01:30 +0800
Message-ID: <20261201070137.360878-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e70ef cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=e4ycz99Eomn38hpfaZIA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: 5HvUadupf-Nquwji3XMa-pldz_RWDnGp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXxXI68ZZmjUHg
 Upc3p2mzph2Wjc0TV0G79yBqtgiRGQupxtIevssFRajxbVBmS9bx1Fj/lQzxoCKCBgceGUd5xhz
 AKoShfQPgfMXeXmyHu0YSgDmiidCEI0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXyYyzs4FiKvTN
 gDfrTywULozEfmERNDLlNE41Zz26HXDR4NNDwQy7j3xeix83cV2kyslRXy2Pip9obovNl/A1/AX
 nrHuE0wdKSqHwiu8Fw0n1qMPe4oKkxADgsX5lG8vqihU8Toc1YfvMEBERKSq+1X0O+Z/PUIv3j6
 Mt62Kq2BZqlkpI0EYyU+5Xsx26xEC9SLO9aDYzTm5EEDhEEaahf/nOXUl5Ft4/GMYwarFwtJCA1
 5NPBdXlPxygO89UFPLpsi9+1VmfNkSNzXB2tpS6i4PnwNzPOyrjupNA8nTKN3YBPlXp90EeWwpU
 YnoJnHDGBd6irdUR7UcbQgMShxqg/w6DAu+0865em5/ajTfhvG+jqTgpjqMWfpYzYme83uCOAZJ
 Yr9iYlN7Hys+3PLEorNQIBI6Ix7X/bwOybEjecC7f50dhvOjq9hV4Tsw5Wq8OAdMgQXE36FsC0P
 +os8Puulvvt24gPSDWw==
X-Proofpoint-ORIG-GUID: 5HvUadupf-Nquwji3XMa-pldz_RWDnGp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

Nord's HPASS audio subsystem has three QDSP6 instances, ADSP0/1/2, each
with its own independent QDSP6SS block and its own Peripheral
Authentication Service image. Add the compatible strings for the two
that are not yet described.

The instances are not interchangeable: the shared HPASS resources
(CRM_COMMON clock/reset and the AG_NOC bridge) are owned by ADSP0, which
initializes them before ADSP1/ADSP2 can boot. That asymmetry is inherent
to each instance rather than to the board, so it is expressed by the
compatible alone and needs no additional property.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 .../devicetree/bindings/remoteproc/qcom,nord-pas.yaml         | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
index e90d2953ba69..ca473e68a3ab 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
@@ -17,6 +17,8 @@ properties:
   compatible:
     enum:
       - qcom,nord-adsp-pas
+      - qcom,nord-adsp1-pas
+      - qcom,nord-adsp2-pas
       - qcom,nord-cdsp0-pas
       - qcom,nord-cdsp1-pas
       - qcom,nord-cdsp2-pas
@@ -101,6 +103,8 @@ allOf:
         compatible:
           enum:
             - qcom,nord-adsp-pas
+            - qcom,nord-adsp1-pas
+            - qcom,nord-adsp2-pas
     then:
       properties:
         power-domains:
-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533426;
	b=wCAfhrnHwyOSEULm/r14Abdf/nXlt2rf2x6beKSRQgyIzudEgV7a1+Dm+wzmyBTFNmWa
	 5LDTGCDbkVMVm8lpBrzAxYIWxR7v5Oh+3J4jzyO3l2MUh6fecciH0FKEQLUn8hwfOt0xF
	 enoz+F45jbbhXhvcqKLOm2uLXb2MwnyIZSfpo7wPNZSQHY4eV8qR33M6wj0eKWg4rZZt4
	 4h3qOKDdFVMvogEIzyVm+Cv7A5yKuddvyKpMZj1Xx6C6Up5MDNXZc541VEpvgY6XabQsT
	 hXVTFtAe0Q9W8tzlkgWAylNqQY1bYvp7uQtOR54zbKmEZSBxByIMOJ7tOddZ7pGK9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533426;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KTCB78vctVz8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=;
	b=OMkf6Wuh1AH3nISCRo/pUP2y/sCRYurTCCwEnUx6FRdDYmQbynAYkw4duud/f2Jl2u4o
	 WwGonFChCW703N5WrWTabN4aAY17ObUsoNbtvZmJU+PtbnryFUfI7TpFKk/ihPLGeoFW3
	 +2or9r84PXeXMLvbzrHpsTBht3KT0nQD7+ja+r2XQeOmSetER0lzuwAmSEsPRmr6pRpbb
	 2p++HS+ea++YXC14wjm/JaWCYVWUDXWRV3N9nZOVXJoXBNWVkufMfZpAK4sSF30Hm7ZpG
	 ef7qOQr4HmRduRbcNfMEVjzeEitqC1hso6k8mHB/b7vNgnHEvYXkFjRcUh45wdb1hew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4RJVTNh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iaE4CV/h";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4649C606C989
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4649C606C989
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4RJVTNh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iaE4CV/h
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Uou3155385
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KTCB78vctVz
	8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=; b=F4RJVTNhJQhzfJQtMVvzPo+xKit
	Wkndaml9q5svCG1vfECQw5KV385hUtedBfKe+A9pWbD/aIeFIbK5XkIB0zBX81oQ
	D1GW0eUV4CXSxVB6BSLAl5OXacJILWVX4ORDv+GFGTIHKPKaBh6I47JKS7UqzQmK
	Ji+5yGnQphiH0jg5Na7SSPC4zOVV+lFKIR3JTOhcqB6lEuzmDtuwYHaYyhyAW3l/
	Cez8hDXavExvpXjOHYxwFzYkQ1lv5grTAgKNSlilVIdRAiWCK0KoD7+0ru7ZIwvr
	cLIsVMCOFImx07OcfiXHrUHAoPeMXwGyzeL/Gt6KUvEGzejt+z/M4GBI+GA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cm826-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:25 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so815869a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533425; x=1798138225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KTCB78vctVz8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=;
        b=iaE4CV/hQ4xishORh/8aLXxSpIpehSi+kS7V3d1GqJRZi1k8C3RHPmONtdWO2SzOvq
         CpOfYKlrBWdoQGXfaweuwYeBiFpiCmV/Y5wWbkEt8YS2JwdmtA/4Y9sk0tXQO6TciNAO
         sBehUcnHZ6vbT4Wkfwon6Xwvej7G2EejDhtFnRxqO0v1rSRzkiWLERKtFiJmkBnL/CpH
         2Er16nfdrjofNoCrbRhO/Csh5bEaysOA2SQAnLEPuRvsrOJPFUjdziAUyen5bL1I9L5M
         cHPVj5W4dJ+g6iOBYv7tDKAL3EO8sMEPs3/ZGTUjo6cHbFeoSNsjVHaMJKzY6wXrcs5r
         kpWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533425; x=1798138225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KTCB78vctVz8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=;
        b=hIHW66zY1CerwDoM3+LIv1N+DM6za7zGJXL6MUDSYERJhZbR2FpVak8ru6FbcqaYwn
         /Vqt90MmOpGKjgjRJIKlpdbUn5rs3w0F4f2tQfIaYBEUjw5dkyMAI4R/p2Cgk/4POtrD
         udbRe+4D8y64prnaVFskSx+UgrjR/Fo5hzQpYddVKcAD5TsK9iX1GNQdyCz9EKvIAlG5
         uZCBiYB6uR1mW6ud/cvNxb3X/tPiKjjKqQRAON2gnt+zPPm4Ccl4rVdxghavHWpSitZH
         oNriNPWPxmhSSyCQ3rGUI4n7oXkvn71D0gePVMJOFu8EabGDc+zwUKtCl8ipFdZUxgmP
         YrUw==
X-Forwarded-Encrypted: i=1; AL+hErHZvlq2H+dRpz9B3jxUovkBnffS8LgMjK/JmcSN1xIam6eNk6CwSEqAKcLf8bEWGJxzkv5BU64W6VqGB2rG@vger.kernel.org
X-Gm-Message-State: AB4q+uFyQxGOfib2LyfhYxZSZFUzKdyPtQcQstULnXXgyrS9i3ULtlSJ
	QpPa7O/qaeDt0wc++/Mv8jmFh/sbCHkyxVcB9vAP0hNvq/vxgdaGCH2TG412D5wZEFyp/etdR+R
	jD4r7QX1U5SQbyiWf0Jh9mQz6Rn/pmX6MBgJMmxUJbyl1XMAr8whi9EI2lzWzXtP4BxMj
X-Gm-Gg: AZFdTZfGy51ccPVKUmFvbOZlUOMefAWAP09rty0IsZ9x0yRW33+bv+RmHiF/vEn/bB2
	ln9GBodeQDp+HR6+FPG5ctZCw7lROVqYr9MET5Vo6Lk4s94v+rIbT+eD9bywvz6z5Zwjmt1wGpW
	oeSGotABkQYY8xBMxNxZs6zf65jDzPuyRZvCibjLlUta4momEyXDXfuwEbaW4+gXVL6X85xajs4
	uYtrkt0XJIEC+68kMk3hVVhyw4IlaOK3N2MObJbKmRvQTH/XzVXpU1L22mPfEg3aqfPPzW8W7VE
	i4/iZqD+U1+4XPXBGTxXTzaKzMzS2h2jVmUrds84abTxEyzggpDpMLPYh61VrOZ5V5Umgncy1vA
	IGum3yyhIj897ZOZNM+e48ryT1Tap9IGcaNAv0BCY4ljYwhoosOGSYC+2yr/aD2lYVfRUYwYos+
	f1YyjuBVv6+ipa
X-Received: by 2002:a17:902:e5c2:b0:2f0:30ad:b9e4 with SMTP id d9443c01a7336-2f548fe8ec4mr26554505ad.53.1797533424977;
        Thu, 17 Dec 2026 10:50:24 -0800 (PST)
X-Received: by 2002:a17:902:e5c2:b0:2f0:30ad:b9e4 with SMTP id d9443c01a7336-2f548fe8ec4mr26554225ad.53.1797533424512;
        Thu, 17 Dec 2026 10:50:24 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:24 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 33/36] MAINTAINERS: Add an entry for the Qualcomm AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:21 +0530
Message-ID: <20261217184700.2460913-34-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX7N8MR0rdfy4K
 aGZyEB8PdLdeDlAlp9xyYYdmyj7vq7zzEl5eA85R21bPfLZftqZy7EWYx3IoRL7PUJ97ZXxIrgV
 y5gQpKtJNK5qPN/LBfbw8r2mQoAzamE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX84b9FiAhkJ7C
 I1fxJ4lkovIY40UVgfGvqfRA7u8uMeweI++46cVBjWofKSryctxDEgdPl3Q7xplGPPmAHeTRU4m
 6lm9gAiLAyX73v6epQNjrci+d8qL46mk8DwzMJDyIv4gCP5pvlPUqpstgX8dmBDO4wFM8wYdY+X
 CxhqroetSA1qm4XgBn7EE6bbPvRExpRqmv7kBuoH47AtFbClYAV+1/NGTIf7g8Gq4QgsEk4wt4I
 eC1M8Fb0/fGOMs2kWjnoSOVnE/VCT0KQhDbY9sjbR/8qIFyrCZpBFrIfsRsx3LDo9Bkf9M8HjFH
 R2pklG4CosH89eMvic+En+4HURvWqJUEt0r7Ik/yN1LKeBvVrxagKtJ7aOmk9lxCy2c15LHJS0q
 gnLKdWrQc+n/qPl+Yt8FLOcgSTIchxi3wO25sVfm6EORLiUFySvpe9fpHyEPdzZnqV1qef+ZQhS
 0IH2dupeQFwbfO1EDzw==
X-Proofpoint-ORIG-GUID: bpGL0l9mxnHZLc5DoIJOKFgosNsPppZy
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b242ef1 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=j8Cu_9a8AAAA:8 a=1fOjjRI6dswQx0cew7MA:9
 a=x9snwWr2DeNwDh03kgHS:22 a=A2jcf3dkIZPIRbEE90CI:22
X-Proofpoint-GUID: bpGL0l9mxnHZLc5DoIJOKFgosNsPppZy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Add a MAINTAINERS entry for the Qualcomm Glymur AV1E video encoder
driver and its DT binding.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..ff1891ba33b6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22878,6 +22878,15 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/net/qca,qca7000.yaml
 F:	drivers/net/ethernet/qualcomm/qca*
 
+QUALCOMM AV1E VIDEO ENCODER DRIVER
+M:	Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
+M:	Vikash Garodia <vikash.garodia@oss.qualcomm.com>
+L:	linux-media@vger.kernel.org
+L:	linux-arm-msm@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/media/qcom,glymur-av1e.yaml
+F:	drivers/media/platform/qcom/av1e/
+
 QUALCOMM BAM-DMUX WWAN NETWORK DRIVER
 M:	Stephan Gerhold <stephan@gerhold.net>
 L:	netdev@vger.kernel.org
-- 
2.43.0


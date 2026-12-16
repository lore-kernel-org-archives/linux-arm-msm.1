Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404877;
	b=HDrV6Qiqw0rO7ga/quElVB4q3ngGn4IGoH1k2FKkZVRXbJxpg/m7HRfUsgXf0RliZr9F
	 9cjN1EQTVuiZnLzJ0xpuvJL6irdwigCx8F5ifRSD5L0qxnDjmA6CYn4AOKiVXxWj6oz3i
	 s1IdzJw3QFo75MUCr6QHbHgwYNZ0+v9mLmhxVxaNz/hBmTRFbVo3vSAM9PHT2sNC3a8Qo
	 22eMXsPt8loyuJD7ts1yFBLxCPZPQeFaqwDTuZG6wpDqmoAPxOKQwtRWu2hxdRiZKgSlq
	 TiT6XmnZavRB5cfjyexFeueRcRVTwCiUroS/LmtXUfEXI8zUVtjjywybFuvthunAsvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404877;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=;
	b=ZAPlNg18vrK8TPjgycb9OUW91+NnfOFAqudmlL9BmL2QXTgWcrmsIzGmRyTwGPfFU7sk
	 wk3ph1hNcpZ3+qkC8m1pFD1ZcincOYPKuAoXbkdIm1zKHuyOsmSjOnBSpMfSCmuIj0rip
	 pWPbfT2ptI1US/8pyxQB4MDodBt8V7lvC28hcjnnxsQQyU0DmnwjDfAEhoBjsdpzZ4/3w
	 jdtOYbaN/Jb5fTKyLtdhkaVOxhVESMGnb6eMnfdbE623miw19d7wkn73Nr6/EOTNh9J4N
	 zyqCitmROyRaBA8SydUEgMIe5LjqPeDMhiJutdjBcRXR+n8mBe5nA+CjZNPou6yNofA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9AhZpCo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i/6eVmJ1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6095D606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6095D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9AhZpCo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i/6eVmJ1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bKU1088293
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:07:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=; b=N9AhZpCooyQKgC8Y
	83b5Q3Fl5LaIS7ok6sONPxK/4cMVHWLcGEa/cHSdcVG4d8V3c9xPF5s94KY+e6ja
	u94qyO6c8hJyjaI7isjeQc++shqG/QqVgXyN7f72R/tCidZofx4vfi7xRBZdLGB2
	kBcOwGNGSHPzHgotzzwYXVLvExmO11BCMr4VEUpqfptURnkohfD/yCep3fooaIK3
	kQDL4zguXBBzPsUK8c8fA4/v34XEQ80m/MfzKGESt7eU8kowavZ1kzKTNFvpoxvT
	Oy6TxC0VI/LmpSm83fa5febGuw31+LO0xboHCXIR2HJGPKiTd5TwIIcylFePG4Ev
	iyV4fg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvjawf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:07:55 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so2429337eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797404874; x=1798009674; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=;
        b=i/6eVmJ1q88UXLC8SDJJVzPbmaMy3WzAD4/vZB+k5uJr/bXt9Tt3NmUOmLQmKBXtj+
         ASHEpIsmGzQc/45UZoVQBIm/gSq0GCb1TO5+r3V2dM8E3T43J9SaKSvZZS0KkZZVPiPz
         YjEqoxxB7IqY4Sja+sQqSwlByLycWm7WZz0tl5q2ve7XVezBjWYCOoVsHcaNC8voWoap
         X/1byAoxLYQWf2JZCmFGMTN7J6FZnePVbEFR479jTxYpg6RcJrUBxEHxRwBR4yPJU2Ll
         mZwwA1MS5bD4Jip1ngRgISOwLhWUISKVFMEKvDIylyqyODVK9+05aqUAQyhMvx3xp7hD
         VU4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404874; x=1798009674;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=;
        b=itJh50t12nhIN1Tf6XQ4/4IwGifoxN00aV9ujx8AzSLThJwWzy4XX9jVEsOb37Wk7t
         rQTzt9gmZRx6uFWz5r2rxU40hftamOJUhnzGhFC7lrVIJA/rO8nF6YLXQMpqZdml+lLU
         6nE35uHrrND+udIPx5pQeTzRP6ePROvA8kfj214zzWptucF1NIJg3/GY+zv2wP1lV/2M
         P7W9n5HWfL727k7cuUSXsqFaXS4z4ydxabxOWX3GYBoQxWDczVr0ZJrJxk5ptJXfl8U0
         qpPgaN1Iok2SZ8Ax1fUFvgM4VKTErf40QTJpOP7wzEl/w1zUxU9NXpkeR9RgwvL2b15l
         q1oA==
X-Forwarded-Encrypted: i=1; AL+hErH3v7dYxNVrRcrfCB6xG1zV6FLvG0F0rxehM7825KrHbrI7W9kvtsiJCa2OSBTM8rYqa0pb/2m4pAZBtgXu@vger.kernel.org
X-Gm-Message-State: AB4q+uH2Avh50UUtZ5zlbLh84Wy4NBGVQCdUnr1ozISZJNuaXiJXkvov
	n7hg/LGdZ8RFxY1S97cnRS/FhZacDpGpLo4wLqdb9aqB4mIhniRXiT2R8ie71f/VDBH6OMXD//F
	eJe77m2ISzTlL/A5gaMhswymKniZd2h2pSoRjyPsqHwvbD1c2AUn5wf6MNnhceT9M//YT
X-Gm-Gg: AZFdTZfA7FSaCiYl3UXLusYIPgr5yF2OHMz/qEPN00CY7yugpzuzz8Ow+lU4T0ie1nJ
	3GnHoCdo2b5quKZsq25qzgcG0Njq60zNoZFJoNvnHA0ocS+fD6/GdOthkqPOp6oyS7wFvTEeKSY
	BL9uCtsKKelfO37zgltHc+zXuZME148X2zcPmq4sf719HsnMi2MRRdGIb2U+ZW9HNGvq4e/JJ9M
	fK0sov/i6J8/VmSTlDn7p9jRq7D1ZC0cl0TtNXDz4fzY3lVgc2TDcnV2b+PTGnwMe6QjBYv/+5D
	cvtgpEMCwbN4YEMNyYp9edcq6ca3Vrj1mp7DkN8jGL23ep4QFAs5ucdTKctEjZdf4b701edMyFV
	EhzDprnFkfC+iWNHFODY/ppe5VvnNCSVys1BwYGcjTv8O1LMmoAUfAow8djPwp0PCgoLq7dlJ8m
	wZe6nqIY5ncYCbpKBrVI7u/VsJLqSwKLkKtmwBbl8Y1mM70PQ=
X-Received: by 2002:a05:693c:8957:20b0:384:6487:b155 with SMTP id 5a478bee46e88-38a54449b47mr1872134eec.29.1797404874257;
        Tue, 15 Dec 2026 23:07:54 -0800 (PST)
X-Received: by 2002:a05:693c:8957:20b0:384:6487:b155 with SMTP id 5a478bee46e88-38a54449b47mr1872114eec.29.1797404873701;
        Tue, 15 Dec 2026 23:07:53 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm1948721eec.21.2026.12.15.23.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:07:53 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 23:07:46 -0800
Subject: [PATCH v2 1/2] dt-bindings: soc: qcom: eud: Add Glymur EUD
 compatible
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
Message-Id: <20261215-glymur-eud-support-v2-1-74c7dcad717c@oss.qualcomm.com>
References: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
In-Reply-To: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797404871; l=1269;
 i=gopikrishna.garmidi@oss.qualcomm.com; s=20260102;
 h=from:subject:message-id; bh=KVTdoZNQh1TXpeZ5F39PFuzK36okt8oVNP4yEZxaDiE=;
 b=7wkBailZKtwcAFqTverdm+PQGOUMDQmp9/iHwq01Ku+cQqmzcvNc/m75rRRStk38Cr+DEVkzT
 761zyBqWmzvAZf0EuCuY0Y19KcVaVEhMCjNe6Jh7S9IXRkE6/QwlUtO
X-Developer-Key: i=gopikrishna.garmidi@oss.qualcomm.com; a=ed25519;
 pk=TkSjNEhrfsj90i3wkABTZtAjLNr2cfYsujaTvyOIDsE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX31UI+DsGts3/
 vIOak1YvJ4hNhCEzMqzrrjpyLVKPDeVhd6uMNBJ4a48ZWs5MtnmhEiNCHMWYwVqaxkvrIfCDrB3
 j4bl4NY+IL14O/Umosyl84R1U+WoT2w=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2238cb cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=EDrkNSEAosLTjyyg7ucA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: WyQ0tgfSPZJ_evW_nAKyNPzFGd2alBXM
X-Proofpoint-GUID: WyQ0tgfSPZJ_evW_nAKyNPzFGd2alBXM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfXyG1UR6kAJiqP
 8qgiVhYW+CNFBNBRuvWALsUefW1XkRlmC/cffU6Zi6A1Kp4it5wJ+CxD37Z6P+qvU//zwgFWPRq
 PnlRjcuOidss3Qi0/crTk195zPxvzKy/oHLMrsT7bqUcPDY2eVjo+Y7s5hMqUE5cC3yST+5mKt9
 ZMVEf9Ay5i65AMufevAPXGOUyNCY8MdN/DK45JDIlWHfdnzTdokej44/3CtvfWjxs1MkyQT5Ohx
 S9mlhoYRmFtrZW43YYMdGhCU5R8PxCnevcYYqj8A1ZepAKsgViBe4jlQ20on07TM9x+EjSkLRsU
 rEyjbH0ZIZsqqGgKsJku1ABHYo2xFwcIxgrAZR/ObeZOxSIn8uR4+jyi684uWXE3qV9wKOblOMp
 LYyJ3fZ3W6QZ0SugJuWv/xydchSftrhHWehGzJLvEwv4DL0WcTOfHSIsGT9K1w2Bl8QI5dxXMNI
 lAmVEd3JOep0+pAg7+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160028

Glymur has an Embedded USB Debugger connected to the primary USB high-speed
UTMI path. Add the qcom,glymur-eud compatible and require eud-path@0 for
Glymur.

Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
index 03de2a542478..81c6d5edf9fb 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
@@ -17,6 +17,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,glymur-eud
           - qcom,qcm2290-eud
           - qcom,sc7280-eud
           - qcom,sm8350-eud
@@ -112,6 +113,20 @@ required:
   - reg
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,glymur-eud
+    then:
+      required:
+        - eud-path@0
+        - '#address-cells'
+        - '#size-cells'
+      properties:
+        ports: false
+        eud-path@1: false
+
   - if:
       properties:
         compatible:

-- 
2.34.1


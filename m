Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992608;
	b=1ME24pfHyBgJx6bK4QQVADaS5uJd81QMhpr3kkxRwR714eFc1UIH0fEvyev4WO9SLtaN
	 LUgdjgedj43ZShgDAhSE4ZhsTzz8jigB6YQ+5E6t/Na5cuiu3xX84gobtWZI9dB5G7u0E
	 awVyZrFZF+2x0jYiCIo374X17mW19i06TTy9DO9YzY7BvaQYXow1un2tVfeOoFViI63Eo
	 Z0Px5uln/4zkcZdhA7k78cX/CDKGl8Apqr+nr9J25hD7mUTbgJFsIImXS6IKba5qtvMqT
	 jwlExM5BsTMxquv+1HzdPcAJK135BzbQ4Ht8k0LWbOeEozvlt4ljCLgicYKC6Q1NPxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
	b=q/YGEsi7NoT/rmCVfG4O/h+3YbxLd3r1iNlbmwyGGqxmOV9MGSfGiSOBPij3T60GJ0vr
	 8qL4lC5tu7FtenOtVcm/ppjKDORmIP8JnkxNvUYRSxgpfAwOSNhwItGT7qscK0wMn+MQG
	 O+oPYLOXK2BVGpK9jMw7ArIPEF/UyJNaQjevjOBQN7CIzHcysUb7xWSCIgvlSP/0Votar
	 Fark11/UWqU0ywrR2raPCnGI7P8pfrIGOYmRdAkWHl1deRdNfz3PK1LlamVt7tuUPa8W4
	 HbqxgPqMK0QAcyGkOVzytsD6TYXL3uj5wCzDh2n1hlLClYbKw1mPxuS0jqWe8NrMILA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9jo3gmv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqwJsU4r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AA560A263E
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AA560A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9jo3gmv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqwJsU4r
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pDLG2380357
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:36:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=; b=e9jo3gmv61amWZXa
	KMU6LnavWDeoXv/m0D/OJRi3nBfEzBoMSN5Sk9S//8/ovPNXq6m8wb8+C4G4uG04
	lVXetgAYqXSm8OdeKNhzzWleAdNadNKXEuP1bCpkRNSWwhdX3iG7mu/TE919v8Pj
	8oDgH+RH6HKu9aN74RqcIhvS1SjePMCGpNg0HhUUpmSEJg++kVRbj5WyzxqUdPVS
	2w7vFRkVEsAWCHGZ/ltZkC6nmp0MOzv0hTbSMwcn2ycVdhXiDjejWh/BWYpv9ijq
	SawgYT7eUWF9HmqjpxFMJ7z9m2BpAFYRosD8QDAKVfTA1wF9vXgvSCMVRvfZu3Nu
	pd/ofg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbackd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:36:45 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f398eed127so12244325ad.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992605; x=1797597405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
        b=gqwJsU4rXv3Mz5CqCeWUSGPxT4QdKmAySLw50d0oKet4fj7iqeOsXzoUJJLZ655xvM
         ULQ7qYRl7baTRjVnEKFMUnJNZEE2hCMgGUr1dZ+cC6YyOgn/WoU7S/3gJ3qwtnCUqdb1
         r9LuLDeLxIjwWjvUSbCGffGW5ll/TqLk2y8FvpG32okJb2h9yR7v9ylZKj9ONMmcoO7X
         dXVb1tFR4iCFzfc83dIsphHwZ5JOFtA18tg64HJl/2a4ZiZtn+0pyiLFLy5eP6GFJVk8
         TUS4zYbpyPlzOxZckH2bcpd7g1MIvoOzEnV7LITB8Zd8L4m6xvfI5hzWXSVC5bIT4PTl
         2U8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992605; x=1797597405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
        b=FkZv0IiJ4p5sxLORfYg4ulfxiESXCjaPH0mVx0BLfsz60W+le0UpGEjhZ+BM/pJgqz
         U53PLantEwncuOTZltxCGFGc8XdemlNXoUzHKXpOEcjjW1ZJCOrbGetIM57sYGgq/DrS
         fTa51iQe+TrX0RNkcF0/3BS4llhaK5v+IU20VyTfZ/qMGAAil36XLgujb7dkcW4/OC+/
         kKNZD5jhu9gymbq99OILXP86uvhSjaaZvPWhFWp+EU6yIuZa7zI/u9fMSC9HBus/HV31
         NlH4AepVy2ntaawISfZxZFckD8ne+ygaWVmcblfLLiitEkatZSgUscprbzQn+GQOQ0b9
         GOsg==
X-Forwarded-Encrypted: i=1; AL+hErGOYj67w/+YUY52Wf1X0/he5dD/T0KSFTtQ/hTJqSyLyDfrPt/jA7vnQmguP4vbhSzwb34+hTmgMMndYzmN@vger.kernel.org
X-Gm-Message-State: AB4q+uF9JLzje2u/RZxE+MOBrBgHc+fVJFB3AlqV+rCkYXyoCaqSduCo
	ArYUoPR0evPBte0vXXdUK87JZqC9o0J/nELXqv+MXlZS7jGZH5lMMSLOINEPtwJWOUcyLjKJU2H
	j9Gwy9Md4xSPQr6+Ri+d7Tdrs72/YJo+o9xsD0boCeGpKrG+KhITPR35dbW6aA7+MTXkB
X-Gm-Gg: AZFdTZddqE21DeLXXrHF47n5ZZUooo5oC3BGCb6bCA17Y9BDpkQWEbKs2yIZ7gaB82v
	rwRiIZIEqAVejKqZZp1TSmk9Y7e4YZXNjuI/5P5yH6cMRDW+pKyBZV5xUNAaWhGXxVcAaTZFNo0
	++JLzojCgtLXmtXydcy1DtM+em0E0GlEAmDvrnVm3h7B8GhkTRwmeiwKJILzvK2BLFUc2Vsa0ME
	ImtGIs1bQ7lvrbiaFNgszz6KwfNngSTT1Ze/SaJy7SFFCBN+8UU5T0ikVN+ohODsUh5yi4yiO/2
	VrudvZAxv7lam36EM9O+ysxnKNMkrytLMHZSjcn2lUyk27i3XQKk1UHuSQMXoZ/gr9ji9PLy0Nw
	Nt+mEPse6Agrs4zU81IS4wZWXqNejKNrec9A6s1AqmwqBMWxzO5Oxe+ZVrOolX/8Ffto7oVtK81
	i1sx07
X-Received: by 2002:a17:903:324d:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f47b58acecmr28959695ad.7.1796992605162;
        Fri, 11 Dec 2026 04:36:45 -0800 (PST)
X-Received: by 2002:a17:903:324d:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f47b58acecmr28959385ad.7.1796992604782;
        Fri, 11 Dec 2026 04:36:44 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm16976125ad.75.2026.12.11.04.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:36:44 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:06:22 +0530
Subject: [PATCH v7 2/3] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi
 and Maili compatibles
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
Message-Id: <20261211-hawi-maili-camss-v7-2-708d817d7e59@oss.qualcomm.com>
References: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
In-Reply-To: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796992585; l=1496;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=cI1FVSWBk8T+I+ZVzLNGH3xNE8shXPZ8fi/s8oK1KtE=;
 b=UnbJKE7756dItPX2gFYDu77ZIzFZEFxC+KLKc9300xKb0F6fXv/tRLnw3my07hpDafHx4scaX
 +WgZSBEpXYKDjv8q4iuTiU/eUQn+GKKIHvc+TeqARDdpoPe7Jlq8fiQ
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX2hV3RAD6O+gj
 99PIQHFzMI+Fh26khsL4DHELYeG+b52e3P/a7tWJO6VOWFuHH6MU8sqrHeoWn7hCoF8FXvsO6tO
 zV1009IdSBUWX9LAJSJLYIQwjRqUhwk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX+kQH/FI8xisz
 kn3WHM1FkLUQzi+cb+ftMRjy7y99K0cYnT+56hBy21JspqzQvW7OtuEuUldDRHiyEQu7MGaBksP
 ebCA+trBaDJXgCFT26saNhbJ1tp+0yrtXG5CjUjvapJnYPpGvi24d0gO/2JOOtRHApoMrBZX5cE
 XF2DTCkWo15D9GZYvpLBXb10gkeAiGNUYM1Kdh68U0+J6uanF4W5ofQGXw9Fah5+U+wPR6izzGh
 ecVE5/NKQvWqcmGDGMzUBUGZWMEK87QaTZhVc9SST1XrellQDUtaXuu5yDavjZwlHEIjNqr6Uub
 YuHGzBgszVq0UT4C5Sg22B4UZenjlPjnly0b2dha2vpUCEYqp7zAHBDb13LvdwvDqWq6Xyo0uZw
 xLcBJpKxXdIG/9AGxCiuJLtHyDaoJ1t8FmN2XiX7zTUpcFNoyzT7GVShnWxdpiewobeERk7VGx7
 RSgZeT7ifc2kQ2oViyg==
X-Proofpoint-ORIG-GUID: S9LqwKiBp6wvyMuxjzKC_S-A5nIcp4p5
X-Proofpoint-GUID: S9LqwKiBp6wvyMuxjzKC_S-A5nIcp4p5
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bee5d cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=Qbo-v1IXpRF52dvEqNcA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110050

Hawi and Maili integrate the same CSIPHY IP as Kaanapali with an
identical register interface. Add qcom,hawi-csi2-phy and
qcom,maili-csi2-phy falling back to qcom,hawi-csi2-phy.

Co-developed-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index 1f1e2a4993b2aff9a1519640bc4e04ca98fa4baa..6ed28e4466ed7ccc14aadea4f290c194431be1ab 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -17,10 +17,16 @@ description:
 properties:
   compatible:
     oneOf:
-      - const: qcom,x1e80100-csi2-phy
+      - enum:
+          - qcom,hawi-csi2-phy
+          - qcom,x1e80100-csi2-phy
       - items:
           - const: qcom,glymur-csi2-phy
           - const: qcom,x1e80100-csi2-phy
+      - items:
+          - enum:
+              - qcom,maili-csi2-phy
+          - const: qcom,hawi-csi2-phy
 
   reg:
     maxItems: 1

-- 
2.34.1


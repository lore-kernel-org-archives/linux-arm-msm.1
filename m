Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219227;
	b=yfP6UZjjQGTyyFL/028m20KKGDSY/WmUauFSYT3YxU1xp+gtJKFf74OpwsOGAF6x/iJy
	 ns5OiDm+COkOmlFnj/xw+ShOIEZUbTnDjoEFKmNZ0AGP4bM2G03ozX2OCKiq7hfxxZP2C
	 CAYhL8Rvq7s4dIO0HQoG3rq09RxFBhONdSzM+awoKDtPvqSLwo2YYCmPkKTh1kAaFvlPL
	 6bUlbZ5f9nGMFLxKe6jbZv638EmhDECYREV49RZDYpKalyyZAlMMUAGp7960SddTThuNe
	 feUG7xiww/AHqYCVtgvflPQySdR7ENOHgwJVXde3mdgYzjV3kByjrQUMgFbpMq3/6qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219227;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xC8Q7Q3vk7lFwT4K19YwPIbsC5BOrj2BcbsYflf++cM=;
	b=eGvXhKTzIS5qSwz8xCdU/02GmhviD7ybNKUCA8wkycdgl/InHaNEMqY5M+6DHEcXr68j
	 l2vEZ+2078tZMAptxEd+hu1M8tnpAn9paeMRF3rdIwCqJel879AqJFfOqQr9NPHxcEtJy
	 GUsLt5qvmkoNelKzVvv7pLzWPjou2Frn7lVV71GTNKgn00cE5aZcivMUnWx0CqaRKTwvd
	 njMNr75o/lXSTssEMik4VbxwenMa3NXmxaYC9L0tiz7ZJ7FqLqAOjFSLcB9q/VO7olZMH
	 Ad/GsrfiOq+PZbGJWImayNHGIaoyXeFRMJOBC3VlhJ8TL/WZNVe0ZdjJAucOYwC/4SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8m2w9Co;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H/Bloqxt";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582EC606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 13:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 582EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8m2w9Co;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H/Bloqxt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BQ7O3672626
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 13:47:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xC8Q7Q3vk7l
	FwT4K19YwPIbsC5BOrj2BcbsYflf++cM=; b=U8m2w9CooyQgDPdORmQcKa/Bj8k
	mvPS1wN/sYdlHUmzTcMY67ZOcne0ajIFdoWeIcHA4pl4CAuYNPplrX7V4wi1JNHi
	ZveEdEd0uqFN1wm04on+Cm6E9V0zBQVu0mqctgSEQz/EjNJ8LOlqaEGPipbO1Cgh
	cvevmF7zrR4GZ++Fh+ETQgdrKhvYwTj5E5bFcc0v6BAXexjiGaKo0rHuO2Nz9brx
	t7jwLxg2YPxuqcuNSMwVc78Wdr6qEEHn2+UFyquFgWiS8wWN3cb3RlhVEUw78lA4
	mWarEv/vW1MAmBAeWS45xgBZIwcref4QyWxYYPKDnQHDhm+4DMiQQ2nBzKw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm3t3q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 13:47:06 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ee30bf935eso2424294e0c.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 05:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796219226; x=1796824026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xC8Q7Q3vk7lFwT4K19YwPIbsC5BOrj2BcbsYflf++cM=;
        b=H/BloqxtGGqAzfgDAhO+Q3UUlV9BB8bOYquobFHWjqku80H9xWs8GYRPBrYrZMAr+J
         9OC/uheGw3q+YzKefWJsYJ02bBI9xcSyr0+Z4L0KN21tqCcuVzAAjoeBdNVABme8H2p2
         oRzJFooCrHS/2yzTr5vQN9GD1XdBjgRCRGJaDz3pwb9h82YMLmckejyW1qd7WWMW3BGK
         nYUZnQWXoqaat4MTR4tVx6iX9lHYyVv7Jsdrn3zbskapYAszUJj3mpQmMXzw/b7IQR0s
         FJbn5u3INve0evmHR/P785+1dQaElI3LifWj+M0xKD9EDSzmLLOOa+JJrc/mcgL/W9cH
         hJpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219226; x=1796824026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xC8Q7Q3vk7lFwT4K19YwPIbsC5BOrj2BcbsYflf++cM=;
        b=XqLq3qLZTTAHh909xYH3dmUDEFgcotZzHNN7E54D/FwhpYKfhtYCZEnygJUuRcsDDI
         HEAO7KnF8UDn3js9H/eHjJVQiuOWAtuOhWM3tPEjiaD40xVgxQOdJSUyd28zXc1A3/xx
         JN25HcC2FKxDP7v86HlfuZ4QMERGccs8+fUbAxfyVm2ICNI2gecC69JZGZQY2HA322Nm
         1JBRrjrR4pSc9455jk1ZXcmk0jbYNh0pgDVN+Iu8X6003i2RDTo9WGiZv+5AJrIK2g0k
         atA6zNu3bysFrU+fR1hTN8k8yJdeq6qcYlmOHDq0PaYQQB+FyGL1M8neRi9qKiFlko4j
         91Xg==
X-Gm-Message-State: APuU4Z+stH6hTtCMwvppHsZcBUovMVGg0NC4uNNNBpvtQYgLECXDZxIN
	w2lXfBGWTAfvhwkDjUmOXTYM9IJJcm1zlieooqz8FUcI7ZEmYzJb49oOKEvZZrdBveLTJ0I5V0u
	Yn8nuY5FRrYJnqkTrDLTmVcdW2Go80wOsFe3TTQVAN9nW+WjmcopNat+t3jR/8JpYbCm3
X-Gm-Gg: AZFdTZdxIg+IuR94cUN83IxMTYV0mJtNhfAyYfy/hjsBPq3YrYGcIdVwWamgwUERA6+
	h/CXlUrK/eApBRrz/sdFn+ojMZVs2vsG+uwRM5jz+j7Tzqgx67l2WexmXSGmLOovqknTTyhFd9G
	Hd2A6FwwNqVQ3kZD/7eZUQsAJsZd75YZOD9/+D4B15bCUz5kMufSXPQjPJy42pA7Q0Hfzxgjj+c
	0dLMEaWjWJnXAMgvmNSCPxogEiU33mov2IhNz7frBx1zcdiiyAUbesKhdeWaKj0dFn48ep8R8Hb
	dHQbXpXJmBjNH2qsZ0a/TZWt7cCBPqZgPudypTmokLQxXtX1LMOPN0Dv6QpCam6+4tBNnhKpxtl
	zuQvOUaqfthMn4AaVfYR+yiFCH0TvP5PLK9rXJnajGcVbSw4WE4SnM2GL7jA3WkENdMm3zdsOf3
	iFvoUsJWrD6QRY6XJQo3qiIzVFgJ2EBXPe5Wm65Dya8oJMmo7RArRhnBw=
X-Received: by 2002:a05:6122:c8b:b0:5ea:bda1:76a0 with SMTP id 71dfb90a1353d-5ee8aebc983mr24427476e0c.7.1796219218765;
        Wed, 02 Dec 2026 05:46:58 -0800 (PST)
X-Received: by 2002:a05:6122:c8b:b0:5ea:bda1:76a0 with SMTP id 71dfb90a1353d-5ee8aebc983mr24425856e0c.7.1796219206714;
        Wed, 02 Dec 2026 05:46:46 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fcf5b5csm195957216d6.16.2026.12.02.05.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:46:46 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: firmware: qcom,scm: Document SCM on Seca SoC
Date: Wed,  2 Dec 2026 19:16:33 +0530
Message-ID: <cfe9dc6360c2af11d0115c8a2ac62e829c61f715.1796219194.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796219194.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796219194.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX2cBuZrmborBI
 eded41zVBFAz8Z6n1NEWJ0dtTyJ3LhfE1j9CuE/WCXo4bRxcPFqUZ0pQHsteR2JVRmEhfyY4A/t
 R/h18a1zTrHfi2mfZ6s+1PkWa0fwwps=
X-Proofpoint-ORIG-GUID: OJQJVHA3tXktmIqG4GiLTb1-bYFADt8v
X-Proofpoint-GUID: OJQJVHA3tXktmIqG4GiLTb1-bYFADt8v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfXzfsWwNt4bwlu
 tuAKv34EHPItms1YXEPchKQAvlV4DvYIrbxnWlhbfwqwL6bkJ2tMrpawfYfl0f1+VztX/q+J9kq
 owjs1PKq3yXXGkUwnKDckpmUiYkj5O/lgbt9C+/ycCXjsNRt/g5EXOZAScSQmN3kP7lJJ5bwjss
 shQqCkIwE7wS0NQJN6qJy1yGghOLf3AjkNUOlNmcQ53LfFHLIjWbw07eXexPEQDDXQImy1dOt5v
 PiwLZQ59YiiRZXq5Hq5hBnkIMYjOSNMal7z4P8ipqllZ12TyVV4nqaZPxPhvVaR7F9B56pw8dUK
 ezBn2GjDvTNuLEUbe5MmRk2kKw7O/Cj/BzATL4CwPzgH/X+z9aBiFN7VPnDXOjV25F58gUHA0EC
 iep+WiFAHoVxLtoqchnxDPGQXKWeKfJiRh2ywwPDPwtsOZ1DBpB7o1jovpW7bJFOjt1wHo2f7pt
 aHSTcax2Iy8SKRVii9A==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b10215a cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=ODRdVJhh_vstC5G3r_sA:9 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020054

Add qcom,scm-seca compatible string for the secure channel manager
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54b00..c52ece62c9bb 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -70,6 +70,7 @@ properties:
           - qcom,scm-sdx55
           - qcom,scm-sdx65
           - qcom,scm-sdx75
+          - qcom,scm-seca
           - qcom,scm-shikra
           - qcom,scm-sm6115
           - qcom,scm-sm6125
-- 
2.43.0


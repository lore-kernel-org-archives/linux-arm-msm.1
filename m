Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514558;
	b=W8ZthGDGRUXqAnR7DbLo3gOwy2ld2xNthwKb69Pa8YKYlISuw9zSCTGNcH1hwRG33nEi
	 gj45YmWcZ62eE+cSxqQLTbT974Ck33kaQbwk3LGpraI0ndpVl+8grDg8tyc1UbxYaxufl
	 d1UdRWfVNwA6Tamt0lwot1rW7R5BOU9VC4aVNt34qGA4zS75Gpr1DBLlbLyyA+Rq9cBr1
	 olvhnIpy8N7P9AgC08QQE10IFSsUyFuS1ETG74PKSz1ghISNba1QDwkD9oxVddTXziVdM
	 IaSWJ1YU8QHt2eLJyrPQwdq5doFILRObeouvY4OLnoJ2S4aObPt41fAGn61YyvnNLJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RVC//F/HI2YU9Jk2eXEtZaZEhqql+cY+oWd6rKBX9hw=;
	b=iG2Rft/gq2FJVko5XaBy3GvyjCVkeVFk0bazMYTnGAN1KdfO3lG7skxW2tt0FEP2QA4O
	 m8P9Y9WuMiMdHpfiFV41WgJDZ+7BhENO/WjWTaFqxMdAJkSZ6hWrcvJZm9vt0O0XgU7Z3
	 +ZlogxP1M0Rt+7mL36hL8lBiCSDkcclojG4G1SYCQpm2jmk4DWIK5MnUk9mfLWZ29XWTA
	 5b942ds6H/5POunS8tvDEb/XKLOlYNXbRS5Z6VUJfSjBdxSIgNAkNuamaj+UM/f/JkZvU
	 6mqrhFh1eUi+wX8VaEF/MXkS4oEXkr8dA4pdpgY6Aq6TmpblipwJE923NPmZuqkJsOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mw+vRTMI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K84kxwqB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B70606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B70606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mw+vRTMI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K84kxwqB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQQk31322427
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RVC//F/HI2YU9Jk2eXEtZaZEhqql+cY+oWd6rKBX9hw=; b=Mw+vRTMITa/ta1ng
	eUxOyt4hqrXF6beJFXA3FVRXupu5kQAcJDNJyMYFhlT+TsCyIOHXHMY7YpPGP+Ht
	BlQMooyxqCKzzKN/PrnyHqhfIAtTCl6xKnb7Lmqp71s5GB0NNLRv7ws+ftGok8et
	lu4sFz1Sco48IlMF/BO88XoCYchhuS27QpgnYufYkcJX1uVEtK98gLwPijAzarID
	upTkDTQ5CcoLoadCyIcmZYrjhxyGQVxLklGnj/Ye64TfMxzk22heu4NMnqtLxDhf
	mX1unT0vM/xm1yCclCLp7Pjk7bQFS8b1d0P99NpmHpc4aFrGA1MBCPpz2AGp1ErE
	LfaWbA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegx3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so164998585a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514556; x=1798119356; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RVC//F/HI2YU9Jk2eXEtZaZEhqql+cY+oWd6rKBX9hw=;
        b=K84kxwqBoWYcR8B29sN2aSlkcgOLk+iZGKmk8pbqj8tCXKYpxFCJm6OCAAYuxa+QvS
         2HcI7nfP4JsgpCo5nBjVUV1r5lPN2iy/erarxUQJUswu7u1b8DRXZofAWem27gye5bOB
         Vf0nI06OyTMN+sarnoSd/pwNpHrceWOVR4O8CZZTdAHjIggIhcW0SVo5vCKh88FBRSeL
         9GZYKeaAZ9FeaMcEIcWUaZH1OrSwgSjfBZe3ksxdsQqCvRolQp3K5Ci+2din4XfRCMCC
         SXag6jEfQrGCjm8BPM4TiNHe/rGN5VU9138bQ7vC11VJxAuIC+Gi4WifgquMISVmS/sR
         bjjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514556; x=1798119356;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVC//F/HI2YU9Jk2eXEtZaZEhqql+cY+oWd6rKBX9hw=;
        b=qISGsvTYMfQYkY6GjCn33A5K8duOQZR9iziHnVYQbY6t0dnuCvpszKq7F6bIHSvOpQ
         OeXzpxpP0xvpT5J9/EocDy2lxH0cAuooTbmlUEJluSqaydej5ih2u/iivzL58Zy+Q9Ks
         RN2G718GG3HZQQqZUNANnoZC0pfp8E6lYmg7ZAyvabSC4EMpkW03zmkO1pAYUOwUn0qE
         LjS7WIbmSAaz74DS/m3N/FZa+r/yGyLWAhKddyR33le16w2xlBvhI/DdjrKkGLQ+W3wu
         cQ0QSnQkHGQ0J0EjZm4L4SklbnmRxoEzwJoBbIslMaQwx0WoZqZJQZ7GP6ilfgT+C0SZ
         KyFQ==
X-Gm-Message-State: AB4q+uF6iqSf/r8k+VN3BWWdprlD1zHF5JGlb/mdW9JPfI4C/zdQosf+
	2G7KGM592DljGUPAWbXWhu/nu4XrIn4A8+a4HKfoYTev3fPYTMEMgMDjMgxM5Ag0aWl4RnjwSjT
	bmTym3DYOPIjoc8/9pKmbIA1zyyDwn/3x9/C67skBdwbwKoL165wuWra8F5hLrBKncaYO
X-Gm-Gg: AZFdTZdBDDWioNR5l6v8HyL7DOuIaD8Ie7HyA/bo5lFiR1FjENeVanoXxWzlST3eOy2
	/hqu6PrPMADKpQ/TbO4zw083axgEUgdrUnNxgumoQc+vUQyRSiOI4sTzdmCE52oEhf0FzkpMKZX
	7/7pnpxt9YGn/7CJ5wLyMNqYwf/bp2ze+1LZSeerhrEI6NbhkXXtavErelEP2XQVyXVlRmtmMWY
	bdnjCgLHtqq2DHyTOgLKHWY3LFNUncOgqdu2JrpI4KMLpB1FvUsq9K/7ATGsyJohG37RdycSizz
	kUwy4LZ0ghARN3MEWWipaWch8blXt7n92gv08VgZw/LeH4XBbY1fsVFtrASEcHDI9e3SXkWH38Y
	3AjtYN8krmAQGlKHlXXifs1TiuTwG4KyY8uF7kk5XeNF6S6O1AKnRn5kjuzzaz2vJLc1LKH+Od5
	MrNC7BQCD6r8pEIaoHS9kNyRcLC1W+rI3DT+ssZJMurSiPYr8vl73+lKz6aLmwu5UjY96YLLWp
X-Received: by 2002:a05:620a:1b9b:b0:93f:735:6c83 with SMTP id af79cd13be357-94f120f3f50mr277447785a.56.1797514556039;
        Thu, 17 Dec 2026 05:35:56 -0800 (PST)
X-Received: by 2002:a05:620a:1b9b:b0:93f:735:6c83 with SMTP id af79cd13be357-94f120f3f50mr277442885a.56.1797514555549;
        Thu, 17 Dec 2026 05:35:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:25 +0200
Subject: [PATCH 4/7] dt-bindings: clock: qcom,mmcc: allow the CX power
 domain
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
Message-Id: <20261217-fix-8996-venus-v1-4-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1072;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UmnBjm65RYAyRksCaBj8R59WZnBtM1tFQaQrAE7GlBY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uvy/xnb8vjTyaYcbBbJ3ENsDg3kbArPhcLZ
 0bI66QVXK6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLwAKCRCLPIo+Aiko
 1XquB/4jg4U2QaUmOieFGqoTKa8mh8owJHbReTLwQHWb6SWvkLQ5GkkBs6eeT1pZgXHcqqU02pY
 q9wI+JvlBCUkaf4z1hoeoaLA4s9KPkWfYurh/8pdYWRNBAYfLlTaEYUnpZg2pwMo//7cPZVDYRh
 ms6+RBG71GrzFiw+SajLmv8FVzzgLcgImxXpr7BT2N8IhlcyDftnnATH0l7mgkeOyjYZ6XgdxfQ
 2UBHnHE6zNZs7kl0/VXIUeEToOgdPKsm9V0WEnaYwXXrpjfqiUbPyDd639nVOPzI29wqfCGFcj8
 7aMK8K2ZtocHM5Dxoee5LevjudkilPfnKeTwBf9mjd+53jhP
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX0zFcOQ0jJsz9
 laFFX5iyPHqltqbXCYqlS3wSjXCa/H7LGGyZOmwkytZoOjoHrfL2d+C66D7KBEeMc3EbJQ/Pt3+
 aLzOcoC06OYAdV64Sg1Vl61u3koAQo4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX9RgugfjbT+u4
 vSQhtfnWuFIFetJW8gfw8EhaASRDt3TdPLH34aDvnI/EYVmdhXaX6H5pCXhk5jEuVp0MBCDS4WR
 6AVMSbZ418rpNI//q8G3x13jTXh24QICW0Ll0KnmTY5OnFV6yoaC2NaIbKz+HWZ72YR7NrFvTOr
 FKV6ejLDWiJi2lLmc/fddUGeDtb1h0KnBgCc9OUAGGlMbC+7ZqwD0Q2u4FCw1/WpEpDlQ1LAlW4
 PrVS0EqW1bdm/vSzUZA6DQEP5yTJ3UpTKk8ROGTF5+rYSs7UCi+Ng5U9R6DejP9fAgjPm7rFPYK
 Fm7JDy8yzbdvgxSlfhJxHvfARRBvzE7DkUtzb/q7FIvuXdsu3JNoViduKhZoo/W/haTXrHqRVGt
 9EWW0nLRPHI8baY91EE8o9j3GqJc5ZWegYQD4AfIymKemZ/ZTENKojq88g/lrcDb7hXumg6nS6z
 PSi5Spru//1nD6IZVnw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23e53d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: rJzTdZd_P1kfgd2b6htl7YRmMAMNW6G-
X-Proofpoint-ORIG-GUID: rJzTdZd_P1kfgd2b6htl7YRmMAMNW6G-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

The multimedia clock controllers drive clocks whose rates need a matching
voltage corner on the CX rail. Allow them to reference that rail as their
power domain, so that the GDSCs they provide become subdomains of CX and
the performance states requested by the multimedia devices reach it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,mmcc.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
index 53ceec9673a8..664e5af64353 100644
--- a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
@@ -42,6 +42,14 @@ properties:
     description:
       Regulator supply for the GPU_GX GDSC
 
+  power-domains:
+    items:
+      - description: CX power domain
+
+  power-domain-names:
+    items:
+      - const: cx
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3


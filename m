Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205612;
	b=R3joc97ZBt3x3g0S1EnQngr9BuR0DQCRZu9NmaowF7yCY6XZdnzV6/F28+amu1M6ceWY
	 9qFY1/LNoTUHipNtxbhLUOQ1asPiKbWed4CzU+TaFgTqYEO40rFDwRdkJyyJ9fP/uzg45
	 ItQRg9HedUjb1u5h/A2Vo0bCfKoauCLJFtHFXgsgiutBU49QyAyA3YHiHcqROHuEs2w09
	 eeaH5n1/XBQGmsrv68nlAKbql80PqbA5HuvMaOSSMU4HEqt12jmed2uuTaz5wX2mwKa/4
	 JCrTbVpYIz3qKS14jHFbz6GEb9j/k/16mKxaYxYaVGEWQQyct+ttxAESQ5ixa7JLT4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lLNvy67hh/zUuo17cSVaBEwBaP+1fyl5N0OjhghBW3c=;
	b=U1544BqSNwa4MSh8f0PLssZWPL30m5hn/PYjCxU3hMJJSh6ydRoLpBJZiH3Nf9ZZtsWB
	 LNMXlLyLX1qqWExrokCQOVuowwzC8XT88uODzoCHzAHiw2YCK5fX79TrkltrNNYznmo3b
	 tNGrXYw+e+ZVviZzTAgSEOngASUCA9SjziMLNWCxIGiCVxztHqM1zdL1N+YOrSazSkDb9
	 B0BMEvgvUh/mhX/4PlkobsMXLFX0/0jDyhn5KucRxh4b3I9C17Q3flseAXQdGtVOzHEY0
	 St/WdV+9kQw3/xkCoUjqemTigg7Pm36StsUgDU3XW4SP+unyI1sDbN4u0MmMpvqJLpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oArmdNQz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EW//gkbQ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9726C606A68E
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9726C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oArmdNQz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EW//gkbQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6Em2382949
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lLNvy67hh/zUuo17cSVaBEwBaP+1fyl5N0OjhghBW3c=; b=oArmdNQzroqwcN1m
	wXvbQQ3gKoOtkDWV1NIK/rQn9MMIx/6xqmKxJryqV9o9gvr5DT4WICS52CE7n01v
	g+bV7DPZJ7ORVdXme1zDtuQta3AdmWCGmeL/rPJtVE+1kWz2edJTzb4zqoiDD+cT
	i38r6jqEyCaWKJjRJJVwNqVj2RQ6e8/DBDbQepfehnS5AU4lqlYy403QnK7F2QxF
	5xe6vgCAdyvbacF7S7HR3br85rTxF5OOkdE4lGxP+9CxscWn//prGn7CljC+3+13
	vhJcQubQbrDpo/YfhaASYMulUxpJuVKOjcFHp+EphKbpMDfrq6ddYTawwHXy3PMg
	nGF4QQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jqtp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:00:10 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so10082828eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205610; x=1796810410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLNvy67hh/zUuo17cSVaBEwBaP+1fyl5N0OjhghBW3c=;
        b=EW//gkbQ/ci/Vrwtc2+R8H4mJSmKGqoQL9NrnPv3npQlkUbcchgaXLDsp2dw5aoxQj
         DDcNFucpmEQS6srNiZshpW+d4mzpry4rp/5W7DOPsSkugW9+LXj3c28u1jf7tXsSYenJ
         xX+BfU8tNziJsfI7FwD9Azv8NgPb0+F+O8rY6e2Q2WXtLIF9qFnKvQHCMNjO6bZEH0dF
         IttGMX1Up9erwS0rRzftYfydgMEhQGlfwqbTAhOwUD48Xc2w6Ogxnw5aXBDM4bs1zXW2
         QqSkpta3zQUt9Su9Zw0Uljiyk/vWJXktpB9KRRrrnR1kk0gzR8zx9Nb49k0zFZQIzh9w
         y0Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205610; x=1796810410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLNvy67hh/zUuo17cSVaBEwBaP+1fyl5N0OjhghBW3c=;
        b=XRyD57yT58abAWWAkGFFPB2rlCNRaxBBqEbqHMlMmBd+in3YuoGIJfqVQe6m72k9SU
         Z0QF7xTPNL3lpqyh6OlE03Z/6ygmblpSVcO6IMWW53Pdco4tIMo5ycxAyoVNDGrjAzWX
         KZYpSI/yt3TCHw7930egMsOIRseveAZ6YRY3y0nMtdrSkTxQV8sATe8mBbKIqr+4nTwj
         LaEbhYbvoghOuLfTp2cLmeDuqAHaXUBH7LmSLlJLoEYPlUW0uGMNBRbi/B3CRFIj+it1
         ijtj6YzXCOnS2UvnU/pMOndEp9AxlJePbjefsCaDwZBOGP5wG5irgv2mHZp3C70zfjLJ
         A6sg==
X-Gm-Message-State: APuU4Z/u9jWvKfrOB+EOpO0FqYR1UyiB9YBt/7KsQmrJBxJNBqK9+yS1
	CwyNLF1H3tkq8Cwu89B55NmLs7365XWrMZ2ZtU3ajpE6ISc8+ETIUkM+bIi0wgLCy/pUlkwQdK4
	1Y3yXssxMFEYpCUxjG7Lh/eS2PDAlSEkvtRpuy059EKMwEnDLpUanaEkwD/gQnrRTSeSF
X-Gm-Gg: AZFdTZfNQFGKrShF7KR2A8cSfWZDJojusbmDlzjDuKk37jg27xrlOXn/CQmMui3z3XO
	9eVaU0B8rKQYGWlSyg+GEdLGsJ6LNAHu30TRsITIHNllr65CzJqotX2iZ2vHVUECOXQ1RGh5VqF
	WIeixvNo2aTCAhlvNUUnP2MIYxOqfRKaTjC7M3fDlCIJmGhjIIybt9o5cJ04MkJMDks6gsvOIzH
	5QGPFvRnJEH+okWzrmcijFfvK9SWffYzQ8bTQ3VGvMQR2BkL4iZPlBQ6S3W1GPbBYRNWVIx2ygc
	jJCTeFVU6Nm2EEqLwXSLHJkkYsiFgx4OTU67bHn8ZpHaUlGT09ISP9XEJm7VI0FxezvXX/ka3iu
	/qtQXdrprdeu6HAWQ+8+6tR1fg5IyOOcaXY0dsuROyn1Ho7JUgf30PUHjfzrOWDm3989e9XZHYT
	gGVRdOP45JsQsCYd81taA=
X-Received: by 2002:a05:693c:41d2:20b0:386:ebc5:4747 with SMTP id 5a478bee46e88-386ebc547e4mr17856406eec.11.1796205609547;
        Wed, 02 Dec 2026 02:00:09 -0800 (PST)
X-Received: by 2002:a05:693c:41d2:20b0:386:ebc5:4747 with SMTP id 5a478bee46e88-386ebc547e4mr17856360eec.11.1796205608990;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm30896170eec.22.2026.12.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 02:00:03 -0800
Subject: [PATCH v5 1/3] dt-bindings: phy: sc8280xp-qmp-pcie: Add
 vdda-refgen supply for Glymur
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
Message-Id: <20261202-phyrefgen_1202-v5-1-0b2b82abf684@oss.qualcomm.com>
References: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
In-Reply-To: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205607; l=1801;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=b92G5NczVP+u6lrMXts0b8MbJ4fUEmJ5769gnZJqg/U=;
 b=d5FJxZ77xvZlbF6929IwoG0VoJXD+HUJ6heUCoVwRv7rgSI5I5gB5vD3n4NCVCt7mrJFkk6hf
 /LAbOSJ30xdD+nliS+dxj7o2+nwquB7+IhJBddOi9JamZP4/qMM5w9A
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fec2a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=neprlRFrkYi1VxbfstQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXwqpfdKH63J3c
 YJpEncnBh8JzbckbFIvLX/KqkFu+Y0yyjBg93KYpywGxc1BrMlQxksb2E+i3Aif9t29WN/J2F0y
 9iJCRFGwVTMRvObnpyB1qzqzf0iZzjw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX4OHT0CVTfnp4
 U3OawuugZkiDtPwzVJS5R40mb6xGa8wD9D3WJyq47qEdOVfhy/erqQ/Q1FhD0ZekmdoaWT+LK0K
 c8wuh5wwjhzu4vT2fAPFYotFc3jCHvdgUyKZMPdjZG+CHsHSPBSj5mauXXFZBIq6sH2sZr+I+tj
 EhFZzjhFAoN4F8nlDjk2dE/7xxxXCbd5V6E15sV1TOwBW7GkSeTtw8dofbbnDvp2IGrhzh7HyIU
 tjGf2gFN6wFk9HB+ZaSL2LGbbr5y5nukF6QLiykAsedQ6e6s4bHehQiLe2SAZgDdKHAnFn/7fRB
 QqZV/18JEARQa6dMzeZUdB2B/79ZfKJah37ZjvNy/yTRvCYqoxSd3JjAmKymGJQjUGVRnOP8xvM
 SaRqq7d54m+7LKwS7nZJ1WqZyr560ij/UTjJ7rXJR8hpkoh+ZKBYArgilbsXimiRiE3ecGymyKV
 lIGhwJSrHrITgcQkg5A==
X-Proofpoint-ORIG-GUID: lH2_AzxR4jZ6Os-sLm-JMb8dYv_ai4J1
X-Proofpoint-GUID: lH2_AzxR4jZ6Os-sLm-JMb8dYv_ai4J1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

The PCIe QMP PHYs require a stable reference voltage provided by REFGEN,
which in turn requires two separate LDOs to operate. Without these
supplies, the PCIe PHY cannot work properly.

Add vdda-refgen0p9-supply and vdda-refgen1p2-supply properties. Mark them
as required for the Glymur PCIe QMP PHYs for now, even though it breaks
ABI; other platforms having the same requirement can be added later.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 .../bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml         | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
index c0a3e1f160ad..f827abaf22ef 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
@@ -104,6 +104,10 @@ properties:
 
   vdda-qref-supply: true
 
+  vdda-refgen0p9-supply: true
+
+  vdda-refgen1p2-supply: true
+
   qcom,4ln-config-sel:
     description: PCIe 4-lane configuration
     $ref: /schemas/types.yaml#/definitions/phandle-array
@@ -280,6 +284,18 @@ allOf:
         "#clock-cells":
           const: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,glymur-qmp-gen4x2-pcie-phy
+              - qcom,glymur-qmp-gen5x4-pcie-phy
+    then:
+      required:
+        - vdda-refgen0p9-supply
+        - vdda-refgen1p2-supply
+
 examples:
   - |
     #include <dt-bindings/clock/qcom,gcc-sc8280xp.h>

-- 
2.34.1


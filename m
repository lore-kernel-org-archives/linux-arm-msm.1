Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730438;
	b=EgGMsHPyILlJJ2YGW6cRREgJ/aEQstK+zAOc1/E2f+BBde1do25HTqByI2ImKvBTTKGl
	 i1isJiKwAZ+NJPEEcUcub49zrsiDmQc2j1Pn2O5Arnt6LAauikcleS5yOnKE3vXRPHT/v
	 3Yy1P7Y4TLzCJ0BJJ7M+PkM7WmDo4UpaeH7cC0XiUegxlLAqK+GutH2Hd+BFabzaGIBvI
	 FJd7aoUljtyJdUXY/hTzogI6xD2SxfLpQE3ZR30TFG6x7NbYCL3nNCwf4amZOspalafYl
	 fpsfyqrhtwA+gEs4uNw391kRfTmy71i6Ypekwc1RzV+BKn6rVr32xOQ/m27SF6Au3kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
	b=Bs2ehjhDwjxH6ul+u/0ZD7/j2tcQFtNxFx12PJ9bJ7LJpWZ3OZgucsBUHioqs8Ug0X4B
	 zJS3877RwbIROBh4S0RuaLX/BXA95rTdXcWfwHfS6nSHyjtV34zrPWRuzJxS6pU6UxU10
	 2OFcI+J90llR/jT5gMsjwb28KuUbUvU9+PPnxF2nCzaVGpwZbqDhz9T/NEih6maoF2yxL
	 x9Ve5hSx0Fuy0GYGmJOkqepka7O6FuT/fGliUMMk/MFPvLFB8QtzaYb3Xc3XW9vP5/5xq
	 N+EhHQK/pNpQHy5Wt41K8tHSDdEHRwr29DWdww1F8uoatCHk7Zqq606a00HMvsuLc4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTUzSIK9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XdXzdSGs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81D6606A695
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81D6606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTUzSIK9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XdXzdSGs
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgACD2173088
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=; b=NTUzSIK9MfRz813x
	NnO/UDz6dZN+YdFeziXH3ClicrJvvqReEZLuGb8u/FqF7Vao17EWXFe76ful0bB1
	1vACCThpp1b36Uzt5BtvBWOBx4D3hdiQutISME51ngrfEmQrHZzBIN0FGgHEC0x7
	exgyLXIeft5rnUwnjFRkUjbs1NEBkiZfR3azqRxfu1HksFboLTGGWphDgAkcNP6r
	sJeVMgNj/Ly1qg8uiqhRMQNx/mtCjmk+7f8pvmtxsckH6/wabG5pIGrECDDHZtKi
	r1TDwy21iZiRXwU1US7JRdYHKXlQICkpv3xbEYMFvUZsjpVqaDB22ZgC3fGwuhQk
	GD+taA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfhugt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e82c0d587so1295145585a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730436; x=1799335236; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
        b=XdXzdSGs9c8vqR3iLPSSYa6hFXtlwFoDcblz09ddQ9W9JDwcdxH6fAR1xj9QpsBpeP
         kqRoR3gYHCn/XSpxr+HfRF98QFxco290ZvpXPOBpIeD9uUH8bndRsdeGoAhta4zYi739
         ZfJKNoSBKPyZx7ItxEBhvMk/rHy/Z1+4DSr8DTYh6vVa350SCq73XHRBhRwzDW0L68OU
         5jRmzPAWWSyoFmCr5aO7KHsUQYCymyMJHaNqGQ+5sHyFXwfnz7PSw/pd0eMlvpSrQNVv
         A6mUGZq1N0qYHyqZQDCJHFEEDj90Eo66PQyL3WgW+MP/spKHpswwMUZ7r+D11y3eyp+B
         2kgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730436; x=1799335236;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p8KilTJ0+cT948Kf6Y6LtXC+bh+BeNlsv6m+nuD8bD0=;
        b=KSC12Dv0E9ZRiNS8HQKfs6N0ThIdJTuGLzJXVImdukjRSWPVQIJpNRxwQRY09MHDhl
         euzI6QYlGdbK3y3trv8Pil470PSviQqIIfOqgNXGge/80iKlC8QpCH78Tq5/2K6nXzKG
         aa6MPv4V7eHmg2gSNLnispslkfSioilDf7tLUHAdnTfSb5BSC6zVHfMSaJRmurruzRGz
         8p3JwvFpj0094BmuMr8psePjb+GdFGOGgzhLIwX6sHfuItxo9Y6qgfYwVHA8eIX7H+Do
         U/MEqf7QDEKRtbzLYmpzp5AGgtIUeThn32Cj8ltppWtUawor+DkCPgF4jM5qZnFBwfUD
         waqg==
X-Forwarded-Encrypted: i=1; AL+hErGxqlwnx9CZAa7+X1qNRO0293H5K3sjd/eOJlpHgK+tT8pdZi65jURMWRvV0R8M7fZDXNHCzRVPRqOw4nfL@vger.kernel.org
X-Gm-Message-State: AB4q+uGD6I2BZeoJ6QQ2OswLXDcCjPBxM73CylECYXWzUjAoIzqhDYJV
	eQFIGnzQJe2pR44xZByh7fj/CM7noS0t0SrvA2K8C1U0IQsKdzS00+3Jy3KZOERIUUT6OWOgSHA
	wQIORw3UoNFxd6LBk3j6ow0T+NJtjX6hpsPguMeRt9f3sX/82AEaXg2TW1x++50HeQUl8
X-Gm-Gg: AZFdTZeMQVUwwJ5siuhqoimE28B/kpLHh7FR4O5dI5ou/+RIWhfTH92oQEr2MJSOkqW
	pzf71rQb9S5kNnWT4CAAaPIDUVXQegChJPvDKiFdr/NZjmlct1g9pV1imnodqw8xFy1F7QdGPxZ
	OWpQYE/eXULOoXtinBMw7pIH/Cw2mERihknol0EM7692f5LTiu8UYZYYXYatzhBYGKWNZkt6B7m
	4hwerAmWS5KB9q2smYjy5N966Gm65Jhj4VrT0+yGTilq6VgwEG3AlsknvJZTFLE+8qSb3dKyqL6
	Se/kbRST2Dt/LukjKPK6IusFQ1x3H5g+1sobsuO1lgNYHH3wtZouoB7/hlXKLxxKAxSnFLOC8KL
	qy6ObvnSf4SpXje8Ze0aPGiBKnyCu6ajwp0i3vcobGoCdkHQ0f/wa4ObdoXkZDdIxsNmOs8veg5
	Cfj4oLg7dHcJVQzEZwDeoarYFvsrncoa5YPBFN+o6cqgCTCTnwcGtkhlh/kxCkh5fzTrcGQu6k
X-Received: by 2002:a05:620a:8085:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-9562d74bfecmr5221256685a.81.1798730435773;
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
X-Received: by 2002:a05:620a:8085:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-9562d74bfecmr5221251485a.81.1798730435298;
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:14 +0200
Subject: [PATCH v3 1/7] dt-bindings: pinctrl: qcom,tlmm-common: allow
 functions on the HSIC pins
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
Message-Id: <20261231-msm8974-usb-hsic-v3-1-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2102;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IYOdbg4J5H7BKpMVjr3PGrqi2fv/YItvv1x4YVNBeos=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK4d1cwifO/rl82lYr7z84ncBbBNmtLDbOwB
 1WaiFkJeACJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuAAKCRCLPIo+Aiko
 1XA0B/44fAq+W4csvVEILwUS46CgxajBOIPwp6zS4BrpxsjoGAylb03Y6xZ72G4t81Qqvpzkom6
 DFohz2+Z2c0QhkAYXqsENF93u6xpe9CO5bejQ+VqnjygbvAKzCg6xSf2NvNuY0lyxfX5SBviNmn
 MNVXPrj9DlFZaL066HcGfFQdzBWzz9nEqjxEaW5YNakpEFeQJNlTL9LaGOiI1ChVSwjM+Vah7gN
 bP3PbLXaIuUb5GjWJWR2R4TqVFbOX19mkD//8F08eLhq0AQYcEKmY8j4tOs5cHATKyBrF6mQL/y
 oZovK5f8lzpCo7hBotVh6iz0/U1jEha0cuOLlXb+Zryzzc0n
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: hTdI_fgXENtNKlZB6UyYJo20ufGDTkOU
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3672c5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=lXUui4PtgMoNHtkLDXMA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX/NGAGFIqOK+r
 5af4gMxjofshyWLmWuoVpvExIv84iAZOLLqPMZxbLpj5TJdF0gZIf2xSbbhkE//SUvJhWFpqM3q
 N2fboFVm54Fsevnug2iW10mMl5jirs4=
X-Proofpoint-ORIG-GUID: hTdI_fgXENtNKlZB6UyYJo20ufGDTkOU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfXxf0O6h/emB6j
 8botAQxQGZz+X61+CdvwCHwJfjlO+g/OYf3hG3+tsWekNjE4Jhk/KDEh8t5aUZuZhxXE1J9tczE
 H14L3hls+JeOGPnAbtfpPWi/4rgUAC6DEvvGomI/RHDJ8HzxFGCtTYidizqOosA2Z/kixtvO09x
 oMGYkSVZ04t2x536HvNJvasYSqj/9kYtB5nPEKG50xLqNDDlHAP099HPogfNd1YWrX6CORyj1cg
 2HZaWqAevEPwCPzIswy5+xwzsHokoX3jJ3roPekSbMXXNbsXcl3C6fycTRkRP09A4ZCMM8xe+gS
 QMWLTKoYw3QOjjylg/kYgsroic92IDXebzsfPDwVOUE8uv/iSKRpacCU8Aq7ibFosz+5YykUr17
 8TJwk33a2s/TU0UQl915X1XgDT4ih0EiuxZ2/+X8NCB8Zckslgf3VEfyh0vDcnxSo9D2A0FppSa
 EQ1B8iuaDrqI2L5p+fg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310060

The common TLMM state schema requires the function property for GPIO
pins and forbids it for all special pins. That rule is wrong for the
MSM8974 HSIC pads: unlike the SDC pads, hsic_data and hsic_strobe are
muxable pin groups (between the gpio and hsic_ctl functions, see
HSIC_PINGROUP in pinctrl-msm8x74.c), and the msm8974 schema already
lists hsic_ctl in its function enum. As a result any valid HSIC
pinctrl state fails validation.

Extend the function-required conditional to cover the HSIC pins and add
the now-required function to the msm8974 example.

Fixes: 1b88672e7fd9 ("dt-bindings: pinctrl: qcom,tlmm-common: add common check for function")
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml | 1 +
 Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml     | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
index a9aff442824c..d9178b265268 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
@@ -161,5 +161,6 @@ examples:
 
         hsic-state {
             pins = "hsic_data", "hsic_strobe";
+            function = "hsic_ctl";
         };
     };
diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
index aec72e8c0621..e10aff02be89 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
@@ -95,7 +95,7 @@ $defs:
           properties:
             pins:
               items:
-                pattern: "^gpio"
+                pattern: "^(gpio|hsic)"
         then:
           required:
             - function

-- 
2.47.3


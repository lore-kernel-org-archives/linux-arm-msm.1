Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140094;
	b=GO8AioY+88CupAjW9mdEsn7al8tOYROXcg69UrXYv83Gc9YUQ7L5ritULTV+sTy6W0kk
	 SrsyS6w4ihwSGRiTD2BO3i99ESLuG0yYkHGA3k9egiXe3FDEiQneSM6x19tkosuJsgdMg
	 7LnpKjqQcSmxGL9f7ys80jf8UnwhRqsLkrOHgi6Wn/y/5pgfh6JY3Iabc1eEC4wV6vnl+
	 ZZAtgMRDab+q1TONIwtulgoC/X0jP4kliQSfmNkADBl5lXKXETBlCcT6dG3q49prO7Hy7
	 95uLuTS3GunCuGRjfdW4aFtG4AQbleGmcW7EIVApef0x7Uw3HCfvodcirT7NpbC/oZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=muHDgdbbUJm8CuQe92hXIYgJE03C+dTL+SaibHjpf9s=;
	b=GbWjN1Vp8HBsyCNz0lQjXaYeWu5HIp8IvImsCq451zVV9HuAAV5B4X/3/FZT9Utdflis
	 M1UaAU5yH+H3gfP8Y7udwMZKLIpmVLnQ4uKKl36whoNLSS5qgSbnWQESKGegmvZ0bAgcT
	 upEA3Zi8+Yl/8D/8hwlGfvTr6DXJLVejYO0gArerET1C6iwtATJSJc17Of6Exo+ng+3aJ
	 xytXJ6NfQgfYmJj25zOJN/lA+wjr/igvEiLZxUmgrfNdxcgHb9XAqLvubwC6epiu7ABTX
	 Jza4Jr7R0J8ioePjEsz00CBnLgHJ5M+y+eeURz7koZVQI7/1ivWVG2v/Y7VM0guJXQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W1GZrEnE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kvtUjNDJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA49606A32A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA49606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W1GZrEnE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kvtUjNDJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7XWP283913
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:48:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	muHDgdbbUJm8CuQe92hXIYgJE03C+dTL+SaibHjpf9s=; b=W1GZrEnEXkJc4P4x
	581aZkFFappzC4njEaTQSbJWjUpEtgukB6LKUQk7qDaLDNGalBIBGo38pFiCYWq/
	9BWBuU1EsmQ+bfXP4T9CtU/OYNgJcw9Cx8XNVw8PwTNMNyLFve/B9bQNmw8GSYeV
	+OY20qRFY3K+LfOtXG36n7Rmtx0JUp0sinNa/Rs9q6ixO5hHzW8sYSNEQX4GsfaP
	sxz/UYGTOpdVYlF45db4lMWvUX5DRrPRyZFuZSTXoLjci5+rjYkwcwvPe641yauS
	s+Rjy6unbTJl3pjSRapQaaDd1C1J4MFYrzG3X1TI9C+5FT3NNvjtFL43Dx83yX4f
	+PjGkw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1vs8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:48:12 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94960131b4eso1174388085a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140091; x=1796744891; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=muHDgdbbUJm8CuQe92hXIYgJE03C+dTL+SaibHjpf9s=;
        b=kvtUjNDJ5NMTzOW6Fh8hQasoVwuAxxR+1PBstuFAgxTqX1HgEVY2mdbok2H4pj/1V/
         c2Bo3UtdWEgEdgEYCbOtC8ieYJTvO/cdaXQcqZWOdyCJoyVUgpt1hfUB3tLCz0qb6YJx
         +72e9S/9d8PCwOjHNMpPw7lzzceVAoEydfTrJwEgV38pyGIBOAFIw3maZRSSrRNZ9v9+
         cmtrPdm8+uy6rKYaC0JjZDN2xnhrc4qpixu1TXVdCO/s1odfguYHxhBGsD8UCHbPIbdj
         Wa4WJwyZiFrMR/3r3kT+V0n530RMeN4D4iU9XCSGZbAIOWOt7aZICdylIquFbCRFM0NM
         3txg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140092; x=1796744892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=muHDgdbbUJm8CuQe92hXIYgJE03C+dTL+SaibHjpf9s=;
        b=Xse15aCwaQMMOGCnmyiMHA7T26OiDVateYa0gzizlNY2WkMCpQoD2JhvqRbsUdjmuk
         Xebv6QtZASgQ6bAx7zydT98IEywNLmD55Ey8lixSGlswxjFwge2TzVIaANGZSeDYXnTy
         vm3KSDRv/jf5H7RQXCToCdCUJBBTxIsj3A/dyOi32uH5vxjwCRUxcilB6fwCbVltop1X
         CI4cOaWHxRPn91mIm7+PwtDHArAt603HL+R8ryeYNgmWfsJXOuVaLE3F41a4uDt6HDfR
         6nfh4AuIDeZ3jK4lI7xZ2m+PWN6hWW9k5ZhUkRXmJwjWCngE6dBIAzFHXdGZhZ7NUCTO
         w/aQ==
X-Gm-Message-State: APuU4Z9EFQNWwfq9t+G6tz7ctFb+sTQvJNQKNx3HDv+s9EOwGebFwORU
	8Q4L3q/1PpHKuCaH1YzI04NLbvMkYExAJzm94TQxDMQ4obr8T2rV8ffjUY8L4xzme7UaegGas1/
	0thIXPd8U6Myedoh6mXpobz6hJPBIQJUy6bCn0NC2cZkrGkWuiil3756YUhU9yQOlpnKa
X-Gm-Gg: AZFdTZf/1bmvmeg41A/FDXZCdbPmjmJEDqUxO32m8HGZfYBJXNxg0gqFjedsQ0yEMYM
	c34a2ruP7TP7X/rqTH4r2e6DzUuBDNw1vGfC9yAlvo+eD+Hx71SoaSbZouaBKuOjp7wvlpbu2Ez
	Qz1J8w7x6H9IJKLRrQ9AKWNMMqcEG/ZOuyRTiPLykAVcdQfoWMdD4YZyveXruYLlFUqwgCzbac3
	tctc+qm8lzajkRZlY6VUHbN2io6ToQc+v7xeD+5PhN4xAMl436IUDohk4bfQ847WVAVVC6CgStC
	OFJB9MFKI35CxwhMs+fP5xdwmgpHsk9jnjgvKr1r9pYkPyiqrPSRrMNrr5fg2040pcG/vbZKJSa
	Q1RsiFbYbKb5tT9qDn3KTocz0kQ4QSefh44Qhj7Dy8o0PQQxnzF89U89N48k2uM4EkolpsKDgMR
	UBBHR2ODgoXmC58SM9pY+gF85TCRe2tsMB+L9yhptoaE+4++YhyVtEyf7Oiwqc76U=
X-Received: by 2002:a05:620a:a99b:20b0:94a:e52:b566 with SMTP id af79cd13be357-94a0e52b840mr2839619785a.28.1796140091514;
        Tue, 01 Dec 2026 07:48:11 -0800 (PST)
X-Received: by 2002:a05:620a:a99b:20b0:94a:e52:b566 with SMTP id af79cd13be357-94a0e52b840mr2839613585a.28.1796140091013;
        Tue, 01 Dec 2026 07:48:11 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:48:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:57 +0100
Subject: [PATCH 7/7] dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an
 off-by-one bug in GPIO count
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-7-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1927;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=x1ZRjUigM7oqb0gFhmhLkQmhEH6t/v7ZmE360a/qUpI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwqTABnkoJalaOpSnD02RehAL+dDJEIbKVzc
 bcJrcC+lvWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKgAKCRAFnS7L/zaE
 w9xEEACPi3ZC5KCRZqdOplbFZ0roq7UDvZUqfe8D4JIyOZmeN42GoLOVxULfZwAb8I5aHy7oc8Q
 ZZEALfbvT5V7BLMfg91KDwC6E36/QzMldQuSiOLVipK8tP4lKiL/HI9O+A2k6mjM5Re7G2bmtRn
 A6Ij132TqqekQUpU3uLnU1mRL7hs9qcim/XhHoXLxbOcP/G03ZqYQir8gyiozU5Pt3cUtn7uORf
 RURlrtffbfFwjASmRBYraNGmw0y4cxmUqWZ28M8F5uDBdG2W1kb4ZcGtCJ5/sQJONYJNa2cz1sr
 YJjdmTVuHj2inJKXfYrgO1pGtL+slukSWc4smYCkuZ8TNY1Ssfd6g6LBsXlqJHk08rR5oQJ9XS0
 xCJFyg+91r/Om1b4kFqQMkxw9GCrFiWWMJQ4iVx361tDPvJYYHETyqRJUMoeG0bPHNhuGH7y6C0
 awIEGND5cq6Us+biRyxP42gUb7osxnauo6gQp+LzlG7soFAtYMuexoygqyk+QfoncD1i7xeAaKf
 PIG9mWrWV51ck315v2stxi7lDAJmrK92NYrNpUavYVCP/FFQxVSaF33nsdGFduDkZ36JnO+Qbkm
 +7RE55BhfrbiEZWot9kw5sUAk5F5fnBHTqPkD1FJFEcyQGZQzHo7csL9gQ2T927x02UA2iCJTT2
 0Ob0JRCaYIAYkOA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: yF5ayEizjQ0ffY1LXF2Ftg8cMGD4ouab
X-Proofpoint-GUID: yF5ayEizjQ0ffY1LXF2Ftg8cMGD4ouab
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX6zeKIr5JNf3Z
 Vb7OifGt+J+N9b26kphv/NDwPMXFPA/8YN0r5lNALkeqeb0uI25le52qmPIDIm1bef5Rp1QPPX3
 iLagrxiwo0IM5UBXE7HOQ4BLowAqO6wjOOXRAGLC/rAtQLRmUAfKxjOdsB3TRMc93ep6Am+2+IE
 BqH9guyvO4nAWHsJr+DRUDtvJokoFt/Bk1IloEOHq5mbTZsE/I+d5XZ8GImdyexROmSYWpbXFgY
 9rLoy+fvgs4t85agN6IsO4n4YFhIJekAm+aJY1Fj5/8eHpNIQ+Z0otpMo8+urdp48YHKIr7mP+C
 7UZU3ATnlXDzGQKBfM+kSjkv40gtSOTh3qhkrKQ99Qe3+p2sJlpPANprVJ+ULfJO6UAzq1FXAJO
 Q9hD2HbzKG7b9puTTY9qFO7mlzJT9m/mt5UV9Zgcu+c4Fp3orpWDqj6BMqNATCqEsqhYGFRORqm
 ag+HwywwneUZ6gs4nsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXzJRDo/h5mTVB
 Ry5xpiRF8rbe+AqsbEHVxVu/AN6edo1VEfq2zh/3kthRfH3Cd/4/beusnliV8aBSKOse/kwTLp4
 1LX7TMJPYQrC3cacRMdW+j1V7RG8Edw=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0eec3c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=fOPHXiKvEl2O3HGZSIQA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

The SA8775P TLMM has 149 GPIOs (0 to 148) but the binding limits
gpio-line-names to 148 entries and gpio-reserved-ranges to 74, the pins
pattern stops at gpio147 and the example uses a 148-pin gpio-ranges
which doesn't cover the UFS_RESET line exposed by the driver.

Update the limits to 149 GPIOs, allow gpio148 in the pins pattern and
extend the example gpio-ranges to 150 lines.

Fixes: 9a2aaee23c79 ("dt-bindings: pinctrl: describe sa8775p-tlmm")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml
index 1100ddab52290093af87250e4181043e924497a5..7e53f389a6993a35cae7b39c2583c0f2737ff584 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml
@@ -33,10 +33,10 @@ properties:
 
   gpio-reserved-ranges:
     minItems: 1
-    maxItems: 74
+    maxItems: 75
 
   gpio-line-names:
-    maxItems: 148
+    maxItems: 149
 
 patternProperties:
   "-state$":
@@ -63,7 +63,7 @@ $defs:
           subnode.
         items:
           oneOf:
-            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-3][0-9]|14[0-7])$"
+            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-3][0-9]|14[0-8])$"
             - enum: [ sdc1_clk, sdc1_cmd, sdc1_data, sdc1_rclk, ufs_reset ]
         minItems: 1
         maxItems: 16
@@ -122,7 +122,7 @@ examples:
         #gpio-cells = <2>;
         interrupt-controller;
         #interrupt-cells = <2>;
-        gpio-ranges = <&tlmm 0 0 148>;
+        gpio-ranges = <&tlmm 0 0 150>;
 
         qup-uart10-state {
             pins = "gpio46", "gpio47";

-- 
2.47.3


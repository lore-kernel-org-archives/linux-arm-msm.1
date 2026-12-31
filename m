Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728847;
	b=UNLS+5hPF+J/q3OcI0FACX5OuvjIEK9JIVwle8tQBsUkv5nX178eBtMsY11zvheR4Gwm
	 Z+5AIZMYyQWFFC6NKAPh1DeU2XWLxSmo0fFBQZ3lANWcb6Ry1YxJfc28hoqtVUxnNSCTj
	 zCMOC818srrjSS4RBMwjnDk0uYSR+4TTE40gpMpHuRyqRdtKLd0mMzR8NgfW6fAEHbPAl
	 PwXIe6Dw/hOXtxi8wL6M+n9hKiQToY2WbyvWYwVrv5s1RFKKsQKZZPWJ8POpCxfchmuet
	 Kkcg1GX2d0XLVz3quq01PZMAeJSaGtLHrYYyNHrZL5ixy5etWF2s/H0C5LFSp96HqsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
	b=GHoxsuBzwqljo+wGFsF8Kx7hGNzvoGRIQ/bNTrIku+fXEoiMXoLCpJtRQkaqOymczYAG
	 QARm2ADDlZoewNaGWHKYv4vM4U3nNChLMoHz9Pq1iXAC0O5aFmLWu3Ocad0/DkmKWdH3f
	 m2QI3ntUsw8Ohr4umqvcxa9b8a5bO/5QdxlXQU3ke+ZLlrzyDdtzcav2HKkQZrjUI8fQR
	 El4gtw44gCNNETzfysAkwdqvGjGr3OHDMN4lC//oHPk8AO5ldqMQv2XA6UtjdWEztb0gm
	 USw982Ym+sADMssA3vbYF96m4VKYM/zXMKkopnzGogMh29A8u5JPG396ckWm9LtyREg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h15hi4cZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHgawzLM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7DF606A68E
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F7DF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h15hi4cZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHgawzLM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCg7XG2244827
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:54:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=; b=h15hi4cZ+PplDETp
	FUgCh5Pi9sYBd4JK8kKdhzXNSZ0B2LmWMm0Rmr9FakU/yCjJikX9h0CDsBeVbjT5
	Qb57B+zcchbd039tnRfY6nr15NN53QKBX05MSPTIlaQMYwrWWdF2AUGtT2qGrHRQ
	z5KISJKWIlY2Oz6gPn61Ygpd8LwLuRddNV64Zyk1UdZpIhoRD/6c5ZM+zQt6/rAV
	FaRBB4pLjCmBxNl5nCaiOMpL4ca+QFOTMkyKp1TSiCktzC7x/2UZ5YriPoa95053
	JgNS2Uf3csw0dFTICIRlQ7QzO/SLPpK6uhiN/rPmi5b1EvgyqsAPzObycFhR+4D0
	N6mFuQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1u5pq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:54:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95452706a02so1142813585a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 06:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728845; x=1799333645; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
        b=MHgawzLMSRrZZ5ItPjc4jrTbdBHCeQ3bED3T8kmOn9HLGXR0/yFp5FsHzAbfEyLWTe
         ZhhkDRCFMHSGqVLa5IM/rjdeBcLOuc2Obije3tGFMymDk2zHa69ooBAlZJtEvE9JvZTN
         BnnP9FsQweqA7/uUySiYXb5uDcYap/KZFAwQCt0sVx/7B81Sm8ot3XBSwBSQXFjR1uE2
         NAIqj4VQMRfek5EhN/q1gO5BNqHcRrwc9APiy6SWEPXBIgXg4vUiuuqMkDAcxJ8CDnkO
         UP4rIF2ES/J+U+2ziI5bEkjqYT2dEJ7HdLNcXSLiwzEIpsHFicDljmsqUfzYfwpHbLO3
         1vwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728845; x=1799333645;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
        b=zxVK+k4LSG+ZQNeEUfK5XaY7kaW/ygh75yEuVNCFHwvemWWCTRyYNcPclTd+43ZB5N
         Aix9hO3BcCpYx6pX1Dzk0/z1OYiePbgH9BXob1LGfY2VXHwjGytvRdB04xbguDGITPfi
         Yl9lIvdvN3qZ0xWn8vjk/JYpUELw5M3ZZYjrAyJdT4vHsxfbk0T3lTHgPELXE0cH8xUl
         z4JrXMJNkvAy3tPLGa7RF+vKV4y6WLqDOsJLua/bK9ARG1Oz1UIkicNxBo+CR2j3nqI3
         4km9A3L5IYzV7MhqXuf26uGN5hmmg3VesB9PWcytj/fQ9sNf7uESBTaOXKx3b7/ie65h
         jKKQ==
X-Forwarded-Encrypted: i=1; AL+hErGSAtOwVSVF6eM/FNftOS1krSU/i6qJ49hF1lfXCeZK4C5lbLVwJz3gzqhwP8Qr7tKrLhnfsA23brXWwPvL@vger.kernel.org
X-Gm-Message-State: AB4q+uFV43lFdwAcbTGhHAVJM2FabRdmqC7Nw2zkcS9eLgbNrPL0LC8W
	Ej/Vj/ofCWI/VASFXRn1w/BBCDr6fRgp6YM3qoppLzZFvK9f/Fw13EbLnOrIjLKIcdUmzRtfHbv
	Ev92pbaf+MLemebitr4ovuMz4qoZrs6Pgmjr916ulh6O80fFAGfh39yPgAanxSj1aBwp2L5OCqQ
	cifRfhyw==
X-Gm-Gg: AZFdTZdS5iKm70HADvN8Vdo7SrG1ggpPvnSdg/9BTH18N3z6G9n0uR0LXvmYkXMbyEP
	Gi0/j94ngRj8w5eR/lawoSAA3pdHpGIK/6Zds2YyO6EZxYpeoeETGx8MvEkbvvLPM6hU/wUBx5P
	cQ5Ou2Gd7g3+jGPvwA803NCSKReMO6p0zW8oRJGEZ5RF78vYfuFCgsq7vXvFcnSFDkYbY0jVF7Z
	df4r6df5k4HeI4mxgFhpyR1yOJ9aX8mL0c4wYrpsU4CHrMYtuKgXm7w+u45T9Y50ApJhrlBg6/c
	3qYMtoCC5HLK0ZnB0X9dGtFT/5dxOzaX4sDblLyNtUuPy9LkH8JZQkV56F3ABrbyl9+dCtb048c
	OK0uBqpkWaOXF6TXL9nS92vs5b0yhCZX1/j18DKZG3EvlAD/hjwPg/+JPQMrsT27hMPd6JVYmxk
	+nXUQz9/lvc594KFufS7X7UE6leJ1uofQs60Z7akyAi7X/mCbOHAMdSFHvWYaLtcm/Fu1U3Dvn
X-Received: by 2002:a05:620a:4622:b0:954:5c6e:c555 with SMTP id af79cd13be357-9562c9bc282mr5637521985a.49.1798728844749;
        Thu, 31 Dec 2026 06:54:04 -0800 (PST)
X-Received: by 2002:a05:620a:4622:b0:954:5c6e:c555 with SMTP id af79cd13be357-9562c9bc282mr5637517085a.49.1798728844271;
        Thu, 31 Dec 2026 06:54:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:53:51 +0200
Subject: [PATCH v3 1/4] dt-bindings: usb: ci-hdrc-usb2: allow the HSIC PHY
 as the ULPI child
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
Message-Id: <20261231-msm8974-hsic-chipidea-v3-1-dcf4819fa96f@oss.qualcomm.com>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1374;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xeh7kvD92abomWgJN2AlWJfxHmc7n9JDbaL1aA4HrxE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNmyFEVdJTfioNKqWtyScQoEE1wX6GnX8XU5ld
 vT5QZRDad2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZshQAKCRCLPIo+Aiko
 1T5fB/9WT5PSKJnhN4ed1F4MznK4oiNes01XeqPnEB3jl8OtCubronj8Pw/b7JpXbUaIM27JBp2
 WkJCTzaG0cMC7rcTuY5VbPj/hzxJzCKFFwSmVdTsvlVzAVBzohapB/fEtqAGiEJC1SPx0eQJeEr
 pflcL22OiedeX4Z7pBUc8xN9iKdOW3X07qxqForCNeIqNAE04UwDqzDTO/D2vqsaKZx6FmZnNhT
 Qx94hiF2GVTd+6otFYGzltUfUhv57tgC9ZRoPEtb7aF/K+FvMTJmaPGpdoZ/Vgbyil7nvLdiGbA
 TKJFu7iCmqljo/pAxjxp6CjdXMAChVnpDeGPa27F6Ti0+pJs
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 6CshQ47-vTMOA3NGAfX2uf0VSbtvUw1U
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b366c8d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=PYw3GZkS7KwsNStVb70A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX5zE+LPNtbtbt
 Q6Amuxeozde+RAZ/zFfEGi2ZlQ9Ii7bdO/BRzbOKiPFF42n1LecCBdt8nLK6LIUSXXoZQoLyd7z
 BMvB11ymB/oxzTt6XmuCKD3aH2+S1YRDEYSHcJbOCmpG23dS6P+D5efjyVDztXu39FkEgB4aKUe
 NzqyQXqmKu5TMoonaae4cBd1pEWqOLFJ7ItTvyWYR0XCjUi5EFX+v2t9pWN6XvtBwV7rOW+Bl3S
 3UgJ+BchjH001joO7tD9Ah32PlitY8UeHyDI7ipGCLrjFofem5yEBhYQ6JvSOKK/iSQlp6qmBAe
 U/RnVaelMdb8M66dlaKHWF1polT43oBJOr8VOW8xk4WhhoS4glZpm7P53cUNYdEjQq7Kgz1XYW5
 qsSkBeRP8hqUPdthp6jG5L3a45j20K18rBdfl94JMEJnUERrL4k7k//c/Fwx5Od81UK5U7s6qGU
 M4/GcfZ4bsMr3g0EPFw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX/9wgEVvAJeQk
 pDk4AkdZaLnq0USQDV8JAqYtf5y3iqa/sg2ah10XAfEduBPbzdO/Ep+h0MlNfEGMoamXjTuOmWm
 C3VzdMsSbSTf/ldtaDdAXnWeZLyAupc=
X-Proofpoint-ORIG-GUID: 6CshQ47-vTMOA3NGAfX2uf0VSbtvUw1U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310059

The Qualcomm HSIC USB PHY (qcom,usb-hsic-phy.yaml) is a ULPI device: its
driver is a ulpi_driver, so the PHY node must be a child of the chipidea
controller's ulpi node. The ci-hdrc-usb2 schema however hard-codes the
ULPI phy child to the qcom,usb-hs-phy.yaml schema, so any HSIC
controller instance fails validation with bogus clock/reset/compatible
errors.

Allow the ULPI phy child node to match either the HS PHY or the HSIC
PHY schema.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 18f828e4d6df..54c8fd070b12 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -83,7 +83,9 @@ properties:
       "^phy(-[0-9])?$":
         description: The phy child node for Qcom chips.
         type: object
-        $ref: /schemas/phy/qcom,usb-hs-phy.yaml
+        oneOf:
+          - $ref: /schemas/phy/qcom,usb-hs-phy.yaml
+          - $ref: /schemas/phy/qcom,usb-hsic-phy.yaml
 
 required:
   - compatible

-- 
2.47.3


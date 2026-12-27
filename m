Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360313;
	b=c+ueb8y8n3oNXBPuuQCILedebXShLte3fQ8B+fewuFWkanTT1BSdBvQDlXB66Zd9/BtI
	 Y9mMq/Je4E1YiIdKL/KgAY+h7/ZOx3K1myhLBcyTTLZpMTkgEgcThAtt/fd4cJInALM6e
	 saHWBIJIb3UeUWhMugtBHxqdwpJmHqpyoRRkAkb1rY5qT5p0NnlszGNEWXYWd+lLzYX9P
	 zfrSJm47WI3ubcQZPfNCqtsJEUg2wxLeM3YBlb+30g4W46j9ih2sGQyhWLBB9x7JjmNgL
	 V71PSayv5M18Vo7UIIyj2DneElqr6KmoTkzWFyrepM+hHFlEP9eEGukwlOMUiz21dEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
	b=uZmyv+/5ygM8Cg3mI6fShhgUs7sAImhmKcA7x/WF2OXhV04cdJ+IkH8b1EIsYSVMQo1i
	 DjnMYzp/XqEX5qeiwIszMOROxeeq/U6vzO3w7ZP+4p2t7g7sAi84Hi0ODp0CMiCBCd+Nx
	 K/NSMYJ9yX1hSyhwCztbOC6JeA3D8yJYGs69BHrPPivhv7Q3CsDPpRPBheZqsQqzH0fmO
	 4eBuQ+IqjKYb9BnD4ySnmkqYGtC1OCSFelG5apgbKOzFsNw2Fh/qGCABZtmnbOp6PsgOG
	 4zjqTCU5fjq+66FMyNS4/H8iWxofFk42+etxh8pmefT9onn7zqqA1RwqTeneFh0hy/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="U6g/On/E";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ty+8f1Cw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3AC606A321
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3AC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U6g/On/E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ty+8f1Cw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR8SbjS1385068
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:31:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=; b=U6g/On/Erd96GsPp
	EDA7gZfZafNIRafLIOwUKXUSKfNDR2hwXYqSJ1+1+2AXMpqMLQnMHYDBS9JM1vlo
	+4l59woRoj25SR6cNiDYyqxQvIjgnFdOm6+dI6hG1OeIV7JprwtVwdgfkSxYGBHt
	b5Pcgn2tW6Jp4tSCokmAc4wuRawRoleqSP/2WZoC6tDfEVFAu7OS3QSwC7TEEsOW
	FpjuqJp6aXfoLERpscDhC/sVFV3c+38ZJ17ZwIyRQ3fbHHC8oP+eHEnD70JZAjxe
	vp4jUgRAYPJ9GuyzRdzUxoNiKuRsY9YrbRuqcLSAJ93CKNMSzWYwoO/FKIUAneK2
	b6/L4A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yj6sm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:31:51 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-954738da39bso491399685a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 00:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360311; x=1798965111; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
        b=Ty+8f1Cwu8jsHeL68WiC/ig4KzN7WCe3IKAOmwxMx7s2A1pJ9wEDr+A3Ixz49F4TG8
         /PpKtOr7kGhqIdwWe586Qg9czeON5PT8PovTZekZN5E+xGBVwJuhvLzH7j1dghrjZXGT
         Ke2F+gL3fUx+FvTI4XCdODgn0wn6VOc4MU3kckc6uj+gtswkHWt4Ws0hufIZkZ2yR9VI
         g+8RjGVAxQhq1sKlXdMgWhuz5LkH8/aSItVset9ohF13jsupCJBa3Xy+31ZyEwefuqMS
         I23V3u0wxoMgYa1kyrB87XzCpejkx72oPixKyJ42FjIKLvqlrUZajwQhqdhwxy+aB2PO
         gctw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360311; x=1798965111;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
        b=NLsjmkRvDRp5fhBriuzwoEWay2EZMPv5JuHJ5ktxikWs6iFXNxx59v2bF6Lh1qwEra
         3Wslz79iVxptHTiUHG3+MwvYCAPT3yEOBHrfOpbj6zfKeLyw8VkKnKDraziyLu74DxUL
         MNUuCPqz5vPdr0Yxq/NNLINn2wl7iLVmR6JqVxpcfC+wX5fTibYVg2IU8D7algzZCLna
         KAtnRmOiKUfDizsPgEolh3yh80GWCcVyO3Dn8Q+6bvv6booZEnnVNpEBDz4g4VzonGPp
         GUMspMTD2c1xVPtyGvFBVRw1Bd9ret7wE/rG3OP7zq8kRk+q5QHiQiGYFTxvlUL12LHq
         IpDg==
X-Forwarded-Encrypted: i=1; AL+hErHXuBKi293G7sqhWdGv7Wumnhgpf8a0E+T/VPbIddT6rmsvse86HKhziX+fxwPBSTpQmVcuz1koE+Z/AzCZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGXn8Ts/ge17PbqIzW36ebzH2sxXA8uscuIOctdT8cF7mTm55wE
	hVlNXBsxuT11KgEvebC4SMWSBNtD5O1UjmnqRjiDVjmg6hqt0n8VvLQI+5w/px3TlSQVRcgD5eO
	eBH0L5DD9iGclG3wkJsIOR6XYn24GX56N5trZufddnmgMY82g0nB6mtpTGNJKywPwk0PI
X-Gm-Gg: AZFdTZfAHgkRkPUBpZGm6ANB6xYN44nenLe+Y1bTW3aqWe91O7oc5BXR62eAtZ019K3
	nMOVazMALMap/FRdqXKyfqMOy9bpY1C9ujBbGRJ5qcO2isS1OHEQ5Q+Bi7+ejma2UULZ/dWHEWo
	/Mj31WL94QxlJvz4lXnlYsc/veZuAxjPzfkGxgWzIlu7jeQ8h/iO+kAvIKZK0qGGog4fVPS0TZQ
	EJNiMxXaPEBCqHmiQTve4Bf1qF8y96oWYtve735kIagm4V79kq+XJkBjB0VxgEj+UDK5eHjYmLB
	LKa2+iuY2IiUAmczKkLyG/PHVN0bTxhVh9Km3SduPfrTJ0OdRtK3YzMclIzJJmgyRU7jrlwG/BH
	rtso+8OdszNHycRUS7CPxW4BAv5lCmzwO0CA9ETo5/Gi8lhPQHEoI6mKL8mViM2VP/Y4K5RZRwb
	UI5B4iWsgfyX8MHhQ3XQ9xELyaLJkNSHtAaZ490PpQx7ybSbchgVdNZYjRj8RIy9hziQ9YqywL
X-Received: by 2002:a05:620a:8e09:b0:94c:b159:dd2c with SMTP id af79cd13be357-9562d655c8fmr2331803685a.81.1798360311191;
        Sun, 27 Dec 2026 00:31:51 -0800 (PST)
X-Received: by 2002:a05:620a:8e09:b0:94c:b159:dd2c with SMTP id af79cd13be357-9562d655c8fmr2331798985a.81.1798360310484;
        Sun, 27 Dec 2026 00:31:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:21 +0200
Subject: [PATCH v3 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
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
Message-Id: <20261227-sdm845-slpi-v3-3-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2379;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=f2+IhgIotBmtUgu1wwhX2iNWpBt5rFrRTRhtT5mNPeE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzfEJnMX0kf/+PPUshwMMOMWCfnYJ+UasI7i
 4emz6t+EUuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3wAKCRCLPIo+Aiko
 1bfVB/4nBeYQ5C24JPEIsOU4j9bB3/SXtYgNvnpZMEoD2+o94CiV6SORCJoZwiICiMeumfRm5UY
 9N11fbRpuH1A/G1JCI110q7z50tOzmXNu14AwSXNHgGi/kuYNipW/OpuVYK9jOoDagst1mgCK2R
 0pWPjUN0CPcEz+9TFCdMmR/jPy9dQa50mfS19KUN3ue/ofMb0dYv0AOEr3c5DdRFIsYTGRbE+p+
 36sVJX/7s3OHEv6k+jZmyuLQdgyn3FZQuR02mL9fC1RMMtMScKWW71+tiMoJ6nx6/hmCBknNKLi
 0Be1dlf/KjOAKzSQ2cpg79tct6KjnwVLZ+mJ+9Fwuo8kIfjp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX0Go5ezGvHF2o
 BgSJSc3lQatpeNI1a5SU+CTCSOAYl86LrO9YRTfJL1IUYIun6LZIbrUmphuKDLpkdjkSi3Jxuec
 KYVEzPrDGXPJuzt9JGTYcjH51lhLts0=
X-Proofpoint-ORIG-GUID: x_AHMPd-6kb1NXmgWqA43jtwpgdBR8RN
X-Proofpoint-GUID: x_AHMPd-6kb1NXmgWqA43jtwpgdBR8RN
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b30ccf7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=f63-u-qYtE3WLQOrUl8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX1IfHf1bP0ZLk
 R7osVf/g94+fvLT3XCqu0XCA2zHztB28oHL/506TC2iGD1LIpbpZ6DYjMFz5Cm1NZzyA2WNM3o4
 frn/beHgtSitYfNGt3rdY4RSxRJ3hPDIOyoGfnkDcgwRQ5GJVgFRRAPc480d4cRoC/4rN+z2sYD
 6jlgRGtkXbnlIj0cQG6p+ldoft0/kSQdqrbivA5muuN5u8ZcwvG9OOlIYrJ1KNLZ2llDmeexdsH
 FLdM0BlaWLP7RlztUkiEZeZ+Fih4/nKcEGanl1N+XMXRyMP5Ps9CMib1RUEVjdELHhqX0EA+I8b
 juaVKnOlv9MGccvCI2fa9pFkfNHInjMRaSU3ocfqHwD/EjE434jXTWXVKe7N3X3kYpQErHQCe0g
 4zyCj0p0sIxSLTaCsiicvgUIURxhE+jSQt5j8VL/823gF1mry/o7KNzqmELHoNhd0M2QdAiQuF6
 toC2o7Lqn5OEIZdisag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

The SC8180X SLPI compatible is documented on its own, but nothing uses
it, and the SLPI has the same PAS interface as on SM8150: the same PAS
ID, power domains, interrupts and crash reason item. Make
qcom,sm8150-slpi-pas its fallback, so that the remoteproc driver doesn't
need a separate match entry. With no users of the standalone compatible,
this doesn't break the ABI.

The conditional for the LCX and LMX power domains matched the
compatible as a whole, so wrap it in contains to keep checking the
SC8180X SLPI, and drop the SC8180X SLPI entries the fallback now
covers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml  | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
index 5a7c5f8c92d1..246795a733ce 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
@@ -24,10 +24,13 @@ properties:
           - enum:
               - qcom,qcs615-cdsp-pas
           - const: qcom,sm8150-cdsp-pas
+      - items:
+          - enum:
+              - qcom,sc8180x-slpi-pas
+          - const: qcom,sm8150-slpi-pas
       - enum:
           - qcom,sc8180x-adsp-pas
           - qcom,sc8180x-cdsp-pas
-          - qcom,sc8180x-slpi-pas
           - qcom,sm8150-adsp-pas
           - qcom,sm8150-cdsp-pas
           - qcom,sm8150-mpss-pas
@@ -103,7 +106,6 @@ allOf:
             enum:
               - qcom,sc8180x-adsp-pas
               - qcom,sc8180x-cdsp-pas
-              - qcom,sc8180x-slpi-pas
               - qcom,sm8150-adsp-pas
               - qcom,sm8150-cdsp-pas
               - qcom,sm8150-slpi-pas
@@ -162,11 +164,11 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sc8180x-slpi-pas
-            - qcom,sm8150-slpi-pas
-            - qcom,sm8250-adsp-pas
-            - qcom,sm8250-slpi-pas
+          contains:
+            enum:
+              - qcom,sm8150-slpi-pas
+              - qcom,sm8250-adsp-pas
+              - qcom,sm8250-slpi-pas
     then:
       properties:
         power-domains:

-- 
2.47.3


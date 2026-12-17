Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502161;
	b=fBiOA5M97nBB6IRGVgEIIb/YQCiEfRoHBkvrZPP7tNPIFeQZKlusRiezKvRjvHaXO/v6
	 OMn9szpot5/fHbnpST1DdVNGIhjwT01ZIaEly9TeS84yTu7pS5BpUmBT2hy1bYAwEfpZj
	 RNUTsKQ2pnshP4+7R+LatJPnBdCvSLZljrF4+RrtYwC31cYPtk3r3sXSfuo5WzpL73ffg
	 xER+K4K/WKflMscI3Jg4yXnTqNGdDoIriHkX1subb8ekG4oqxe39CvDrk3Oe1XGfLfTdh
	 O2SJkVix3J28zUiKgcYnhutQkcOHN/BWiJ2JlMx1c2cAOKpCcU4SgH+EJVPlscW0N0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
	b=npLg+pSjtZZhbFamPEFrmJrvirio60ZjdYc0k2TJBx13UjdtY5GMaX+gRY62qMUfLkZg
	 XU/npx6Brb+ek2gBlLE0GAYFDERTFsz5moJTl3GERcQEUwR53yb2hnRQ3Qe6Z6fUinP1N
	 cBVV3jcKXJuBa+Cl8WJV65DOGBEH/vA1j9nd/SIMX1vnhzuSoxgy+ieBajCmiu/nJW6M9
	 lpJWGqqUjuN03pB+ZyrcOk3Vg65CWxxfnj6zlmRAfIfmjwgW586cg9QsJujVwDZi5RFrg
	 dHvdqGJNxLpOrR/kGwV2LLlvwCFT7sjqyn0PBAjKE+cm9u3UWZcN1S2bK+jCcbysh6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnUF08H4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ER9RgujG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7CC606A6AF
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F7CC606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnUF08H4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ER9RgujG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bh1K2773855
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:09:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=; b=cnUF08H4CGCwvpDW
	7ucm76GWFWEKpE/LCvE/mYX3qJM6FrB3qa68LF74oEJWfMqK9NJhmETFJAOYAwKQ
	kJg27GIUYQUM1Ajs9OZODyFp36lj4ykcBSVx5wOxOgZqoZ+JUkUk7s+hvVELhDQs
	iXtab7gRcD7aHSL/eY15Tjai9yUAl+oblt98TvEva6aBcN6FlaYDsLRZwINELk/V
	PpANbwsccdNus/6daliwTCLUCW6WOOSOa8JuKOH2jhxp4aGUVfY57d+dPCMd+lOE
	nxCVBk3e9fd+GjF8LPdGemKt+N4tx4yp0F6XxBbFB5gJSMjThRYZmg2bRUsHoBx3
	Fgd2+w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygpdx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:09:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b03c45677so116808485a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502159; x=1798106959; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=ER9RgujGB+f6ssKsFDSbZCZZFO0n6/PLoRz5IaTWDSxDIuW0cvLIS9z15U9GRiFRu2
         Uhi+C6wQS/biCsa4irFgJkPNsKogJ/SFZi9NNbDzaQhLUTIJMNY8GqZa5Brh5PDpLN0W
         pbLxtnJUXmv14P01zdPuql1qwlC6btb2AM5SFjfqUnHZ0y2sooW2zgNh0DwLzXYWG5z7
         OtE66ApB7h4pMeBqQQ841CnzGEfae772HxEATjneinuMZDNOOQsNT3mVYrHO5CrTefsr
         cOnJxUHTLX6vDDRAhweiaT6+OiIdTNspvW8UYEMn68ysI+MjJWZEVLUIiPwUNSt//Ctj
         Vj2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502159; x=1798106959;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=1/AAEIKdtAe8m7LlOfXBTNZvFcHVeXqJtTnngWLAU8+R4HP15xQpkXVqpmNRh1/bd1
         BaLQh1HsVYnWFS3JX5lJ6abwtanVksy8p5ECNhXAo8WRbc/gIO/dtZMzTY5n+ILwmb7r
         gWeDDrKbKlHcyJoPGD96/PZaso23l/LL7YwvWfhZhtO0em2Zcn7Wc/61ViZEnm/oS1UH
         aKND72SSYGCmKb2vxEbsNmClsZ5Mv2N220VGmlcMrCVdbWWxWs2UF1PCIoMDZFVFMELW
         UwYH+3xj+KnsZHxtHPHBj3sxm8XZH6LSm1zNZhBlQGoXdvacbJCwsSOUz5haqqw2Aeu+
         ImBQ==
X-Gm-Message-State: AB4q+uHBN+ay8TuCS3tiTQrA9EH7WoJPkiad4dph1a7Ny/3CyJ/KwM1B
	osbv2E4YsrqPWuVffd+IFufgHPRQim8P2F4QqLPVH7/BZjbWbYEg+KNSKaTeN6gpWgjMzOcjZic
	VlsTIducAaFHu1llEqbDC2YUqLnYGayw1Pkbq/yMkfctrjJlqpGSi8MewgiJ4AVONSciI
X-Gm-Gg: AZFdTZcSSRuGaf/Lw7eqOIpPPaqxu2F+mBgGORALOGnuSshWrYBeaLqLykvX86P7Hwo
	Dms6f4/iPMjeInvCidVIr3hQ1uz0uqWFN0PBU1WfANufuR7ZfhLn6b4CjSrNjfj05C2Tvrb9TP3
	3ftFOghTBtgFCZr+SNb6M3V+MbYP3Bv8c+sT2h4FSYy3S7r/JfC8b2opL2TPG5MoP8PPe/Wfx6t
	uO4vQvD0Jk7Wzv8BnplyrPGhyTRuyOzuELif0krGfHTyAKYHT48pDKl8b+HYGBE8lyScT1jYiSp
	vfZ4mN0lMeTqsDNRdGDLX8Rr8JMhaFSHhwQgZOEllNkUYsBA8yQA9F0N/8JbsOurgJK0+AlDp/6
	hLCHaTzJEkX5Y2EyqwqLT7YcA3ozsm3py74v48KT3ZvWCnRfbA3T+eK5wVQw7PtR53diC3fFg5V
	ee37lKlYABaCGF/m0rm1swqOoQO+rxoiRFkRp1Gw+2kM57fOud7hpm8wiyY+gsXBcDdM4vRdUs
X-Received: by 2002:a05:620a:c4b:b0:94d:81c9:82c4 with SMTP id af79cd13be357-94f116212f9mr201486285a.26.1797502159374;
        Thu, 17 Dec 2026 02:09:19 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94d:81c9:82c4 with SMTP id af79cd13be357-94f116212f9mr201483885a.26.1797502158947;
        Thu, 17 Dec 2026 02:09:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:00 +0200
Subject: [PATCH v3 4/7] arm64: dts: qcom: pm8150l: add LCDB regulators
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
Message-Id: <20261217-sm8150-display-card-v3-4-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vFZdnIVDELGQorrLXqxIgOkdgfdot0pm1EFYHmCBaeo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TCKYl3GKQvCdYtLCR3YZ4Uz6FOPo8HxrO2W
 c7+BzBBR5qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wgAKCRCLPIo+Aiko
 1fYSB/0es67vtOcHQGvqacL6JbuST5kYU0ffguMuqhc9ZeDcUGi10Qy/75qNXSjJXm64Rb9Yt7g
 eqRHeFy9rhnqcWqiNXj0FSPrOHrF7fpj2+WLb44fYbtQim8lu8XwA8bvPRvmFNkYcajQmKev4tq
 RpolwKR+g2jsA4zf8Vn8AXh5WYcEJWdwhsdkM03qDf3dzPHnQwiNF4kzkHcSbuAvL2asvREAiTi
 kZa4zfD3Hlr2jcH1HA9VpjL0P/JIurahUXo95NcCPIY43kdvy00jaVe2TfDiJqIFJ0k0Hh0nhrd
 K0EbCQoUf9F0kqSxzUALEyfe0oMV2wiKciJFwqOJWxTP6RgG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23b4d0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=iSqtJsaWCaQ-tE2kz_kA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXyUXamwW2sdN8
 qSNLNA+DjKxY1KtNtpmZWPzHovb9lCczkMwdLD41jM1dXoH9wjGLKW5yL2sFd0s8xpjjnRyadIJ
 Ms+kuqteQ1Q6G/6d6XolJQQVJe4zXUs=
X-Proofpoint-ORIG-GUID: Rd9odoAdRMcUbvVqbxc1GctwJXwHR8eh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXzNzsj8TTbAV0
 bX4KUfnmZJinsJT7N5nPtoP8XtGMiyM3su4YabI2F/mJFaAE80hXq+W00/enfhaq9L6E1nL0CB0
 LjKN3I1btuJoI9B4Mv7QhflfA56wudDwsPHf2mcs4HTiXZ09YfgSPnAl3qrEuo0nQf/X30isMmD
 4oqh87SAsYO8nUyYGfPs6MjGTiLdcPiAsvldLoRsz99no8OnT9PtXG7v941iZq6WHgJgpREb1zI
 GYMsN4OJer/owc8S9xUCNtua16aalFIIay8h3lj5lQbf597L68cJSqsNkBggNiVchf4PG9zYlRe
 ibODejMwB5+jIVUpDYcr6b2ToKzkiX7fhPSkYvbQR1m9wxoj4Fh3sBed3BQiWDhjHYKrYh+U04I
 j9/g6Io3cxcuAVa8Lu1kUT+x/S11g/9j0Xc5ELgffOmzI0yTa9yskVxK+nMjsz7WlKSTCcK4qMF
 HnGDR2SY3jreHxWWkyQ==
X-Proofpoint-GUID: Rd9odoAdRMcUbvVqbxc1GctwJXwHR8eh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

Describe the LCDB block providing the LCD bias rails. Leave empty
regulator nodes, forcing board files to provide correct voltage.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/pm8150l.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm8150l.dtsi b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
index 3911d6d0d2e2..8d2136d165b1 100644
--- a/arch/arm64/boot/dts/qcom/pm8150l.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
@@ -141,5 +141,19 @@ pm8150l_wled: leds@d800 {
 
 			status = "disabled";
 		};
+
+		pm8150l_lcdb: regulator@ec00 {
+			compatible = "qcom,pm8150l-lcdb";
+			reg = <0xec00>;
+			interrupts = <0x5 0xec 0x1 IRQ_TYPE_EDGE_RISING>;
+
+			status = "disabled";
+
+			pm8150l_lcdb_ldo: ldo {
+			};
+
+			pm8150l_lcdb_ncp: ncp {
+			};
+		};
 	};
 };

-- 
2.47.3


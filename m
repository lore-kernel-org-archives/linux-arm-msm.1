Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508074;
	b=BgXIr8MKTsMa42C+OMycfFnOijrgzlQqxuLRf8dvkwwGylpumcWUm6r/E6RiC5F1l8HA
	 gsWfwej+HOCUaOsEM9RRxWZKPEFkjneyflxdsPWg0wY4JmwVh2y/xX4JIVCBdfXUixOo3
	 BbRNc4Sva4cFJJ9mkBGOYi5swKAtD1EfqO1ryXacaNUpI+ty+/P1br0tU15c2oAJJQpFO
	 ZGSOtaRhh0qUdM9mZadfO/+hgMrYYB3lq7l8M+7FPhH7/tpBJrTc/RLs+qRjNm6AgTgzh
	 OAGknsWs3Vz0/FTMCupzh+mpAocyquc/RHisR54jfrb2pudWhpEQgyGmhSvcOF5pHhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R22OGf6umTMSCYiXJHi2bf/6HYnNpiNNc/R1ZEdLlL0=;
	b=WCw88hyhqI8HERwu7TpuEmg9FXxW2sGHz79YF6Naz6JoJkrq+qkkTtL4Kz+UZm7qsJvU
	 TbbkwHu4GRh6vmA1kn5IEcCoIS6RYyci3M/HR63P6XmLuO51bHAx0PKBnWEEmHtcvHOv2
	 ApBYkx59zCDRViS0SOyzKVexHVtDbyGtGIiSsAqTY/u+UozT/J9J+JJwD0v/SNmYn6LRr
	 xq31tU8kWWBoN03lTmKPICJxOLy6HO7PbscH26eOuw5jSsz1lbOT067Wo9dwt8bGINpsq
	 2UfBoeAoeHbNdJ8ZhabpAnoUZHgbpu9bU/2ScyW1HHvNOwLjDq8fnhBf7OBW98uxgwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bgCo2Xmq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BDJGXxH1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6CD606A32E
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D6CD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bgCo2Xmq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BDJGXxH1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqxM1023183
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:47:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=R22OGf6umTMSCYiXJHi2bf
	/6HYnNpiNNc/R1ZEdLlL0=; b=bgCo2XmqF5IKNg0G1fgZ95E8C5qeW4LchrGiSN
	9oxo0P0GfeiCGANIj97KYEjXtueYd8Gxfvt0bxCslOdxk8d1a/hv8jlCj3tmftDA
	SNaBbwwz+Tx9A4+cUOgLB9ziHk2NwvfAvOL1dEk1lzctuX8T3K/+t7BxwVOBMWJ8
	oZGYWVzM/9XbmF5JwiP2R5YCH6rV6WdsU7u3HeRPbOPaI8A9M0PEEGsaNS4dwhVh
	BuuUgHnmilxXWjIViM0kdHoWXaYmJxx7BcdKyU0rrZsO6l+OmSVpsI+vQEDcLaDy
	3s5pAkscKJMBzcCnacRIZK3oDySXfP5t4SrOmVOkPmmAgRRA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3dfq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:47:53 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso683717a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797508072; x=1798112872; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R22OGf6umTMSCYiXJHi2bf/6HYnNpiNNc/R1ZEdLlL0=;
        b=BDJGXxH1vNTuLNE6GVz/fijjGjqScTJ76+EIHPbTzWWPMsvWl1WrProoCl1z3dnipg
         7VusWUNpzNMbHiGX5mrHIuCqykrCbsmiRmwLQDM/gVIw1zlRS4sjrq36MyKy2JdThzAI
         cnaxp/hLRfj+KBKv9x0iAxHvuA7K9CcC27493x8dmrRX8ZjUkdrmoAFxbjfES+DVAp51
         VVocmQLeJZxi86z8YTG4YFWeKzdsb1/uVxfRVIZp7o4AlMPj08JNQX3ONz5VE1WUPOcB
         mf8GoCgRAq4LUH9efgnHGaFjAUUDXVNFZvpJOu1DXNFVNhjHwhBWi43cTFRsJ+Qy210Z
         UCLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508072; x=1798112872;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R22OGf6umTMSCYiXJHi2bf/6HYnNpiNNc/R1ZEdLlL0=;
        b=2sSd9SJVaXcW+7jxkxBIUWLqdl5jMPCzMZNYOsPnv7U1yk5gkZeMhlX/W5HtmMMkqd
         IeKqQNc1hUXw4EEnlfs0E6uO33FlMVQWQJICmZnUvXiRYSng+RT4C5ji3SaBXB3dNe0w
         dHeslIdD7Lq5G5Ix9+HupAVgK3DE6sYCu8ugQRi0bB+XX0/rhjd5Nsqsd+e/FHEqocrx
         yGHki1wnow3n+IO9H93YInhFTnq+Mx7SdWnwSq1rtthVsPbQ8SOjcAJaPvaaGJDKnLu6
         3Wptm8nYCdy+ua30W/st0rxqBbV+Q39S+Qm91FRRg+CngxSDB6cEwD8GUgPE1m20dfn4
         Mxdw==
X-Gm-Message-State: AB4q+uGJgIieNFDv8akyOF6+f6AZNhmYRhBEPRCWtoVCIAG17HRZ+9wQ
	EJNqkl3aqYdjF7ApNWV7LY71dL6IR/34BHonCFi/B2P2MVnPFYoOYoiJhG72yIi5Ozmw99EuOUx
	1yIv4mXw8ipHcFk8w4+opCUG+QwEuRT93Y+Me8b3RbQJ8QF0bzofyY/F4XSqWC4fPvmlj
X-Gm-Gg: AZFdTZdqU64qVZwQT+IJfHPptcm7dx7JFi/H22xpXL4/BWLxZKu35O0rwl4FJGXkkvO
	rvuLaUiZOjOCVv8hPlh5LLRl2PE0u/sszQRzR8f/RFYOgPMUBhQroVXanXdOrbCy1rYgqtp8zBD
	JpBsmnS7nTUA3kWo6VA1/bBH7s0xiCYwvLOX3GgHrArz3sRvC5mNwQvJ8pYeffDBr7t7Besk4/K
	WuntP7La3AB0szldds40y7h8wPndQrdDn4GOJfKClUpybtWWxSbcEFQPk7qrghDBvatZyLVsg/T
	9qEpeC2515r9yXtBwssw9h+oqoOg16MZTN5ZwQ17+ZRhxAc4N1lARzZdFGgbsaUxuDZaUw8QTlU
	0/eP+RnL0NqhjC+7+I3ojSDXBzCzfvtRxAq21Sg/YSjn9KV0CiatsNCLCkAnmLUrFguKA5Kenrt
	Qgles2t+t00cUZjJToh819
X-Received: by 2002:a17:90b:2709:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b9702eacefmr1092249a91.58.1797508072389;
        Thu, 17 Dec 2026 03:47:52 -0800 (PST)
X-Received: by 2002:a17:90b:2709:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b9702eacefmr1092231a91.58.1797508071888;
        Thu, 17 Dec 2026 03:47:51 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm16247391a91.13.2026.12.17.03.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:47:51 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:17:44 +0530
Subject: [PATCH v2] arm64: dts: qcom: sm8750: Add UFS MCQ and MSI support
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
Message-Id: <20261217-ufs-mcq-msi-sm8750-kaanapali-v2-1-3c3c2c46156c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAN/LI2sC/42NQQ6CMBBFr0K6dgitUsCV9zAsamll1FLoANEQ7
 m7BC7j5yUt+3lsYmYCG2DlZWDAzEvougjgkTLequxvAJjITmZBc8AImS+D0AI4QyJVFnsFTqU7
 16oVwFMLkTSkbyS2Lij4Yi+9df61/TNPtYfS4ObdHizT68Nn7M99+f6ZmDhyKzGb6VFmZ6+rii
 dJhUi/tnUvjsHpd1y+Z14Qv4QAAAA==
X-Change-ID: 20261217-ufs-mcq-msi-sm8750-kaanapali-322e5d86d61f
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Nitin Rawat <nitin.rawat@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1697;
 i=giri.goriparthi@oss.qualcomm.com; h=from:subject:message-id;
 bh=Pl0xFFsViE+IYdfePL57Ftm2x9yZw5wiF3LBOLEkK3I=;
 b=owGbwMvMwCVWK/tGvsrB6SzjabUkhmzl04+XsrsmzsjgPnTvwUKngm37TOw2WZ7/fXVh+cTH6
 Zln3s7l6ShlYRDjYpAVU2TJXbrpnemBjLxdN/2YYeawMoEMYeDiFICJ3HvF8N8nX6W/MULpT0Lz
 tcMzdA4vPZOn1c9Teed+aVlo/XOrVXaMDCvKn8bMfcDWGHdjVvD+Z6rnDr3WdJ/g/+vXBjfJg6l
 8i7kB
X-Developer-Key: i=giri.goriparthi@oss.qualcomm.com; a=openpgp;
 fpr=6DA5B2EE35C0686EBAD94E037D1DEC1F7A4042CD
X-Proofpoint-ORIG-GUID: n0iHfZy4TyTe-O9k6lALFBFmko45QgP3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX6WEEPknNIP4K
 noTyrTCyHgW574he0+hMeS/8Q9koBXULq9DspP5ewcAvy/rcKL6ewDgTrnIFhFFo2uo6FmLuGbj
 7XNcl60EFbVVwiMOsazRPtaJk5qGC68adJJDxv0O/ayLWYCIhVaprcDvejIwdqZznWhO4FtCYI9
 1OSKlcL0/C3v1Ca3LDXMCcAxZXxhXIoIXi3VAMVaTJsrihlfjMQSpcoM0PULj+hoSVIl7oW/7Hu
 twZs5CVRlSRuKMMvHCWENkYxG/fZWTzqUFyzf9LvaCZ7ya+UfTIJVs4I8roDjhsjriAEFPDkaEt
 7kCa+axs1Ssh1SBLWSiwexPiX0L8/IuzrmNw2H12t2MftI449vmuQhsewd5VSRfb8gPXWBYms8Z
 h0G6jJbOdUm5xj4gB/Q9Y3sbAlzFIc1TOwgQ9eD/YPPhWXfnkaXmMYC8teQKADtKLoEkcvPQcOy
 bwbRdBH9OdRxFlMLswg==
X-Proofpoint-GUID: n0iHfZy4TyTe-O9k6lALFBFmko45QgP3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXyjAPgTv73Dqe
 DoIhpznRyVFVR2t/PwXTSn0JbjlrLO2PwE/rN/zdPcmc9fIobOU/b0Um2a5guPhDJtakjDchRde
 MIjAbWKdWFTD7fmJLHfUrjxBZ8ntqSc=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23cbe9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=4Ipm73td55vxhAJ57gcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170046

Add the Multi-Circular Queue (MCQ) register region and MSI parent
configuration to the UFS host controller node on the SM8750 platform.

The UFS controller on SM8750 supports MCQ mode which requires a second
register region in addition to the standard UFSHC registers.

Additionally, wire up the GIC ITS as the MSI parent for the UFS
controller, enabling MSI-based interrupt delivery for improved performance
over legacy level-triggered interrupts.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf..beb526055824 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -6130,7 +6130,10 @@ ufs_mem_phy: phy@1d80000 {
 
 		ufs_mem_hc: ufs@1d84000 {
 			compatible = "qcom,sm8750-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
-			reg = <0x0 0x01d84000 0x0 0x3000>;
+			reg = <0x0 0x01d84000 0x0 0x3000>,
+			      <0x0 0x01da0000 0x0 0x15000>;
+			reg-names = "std",
+				    "mcq";
 
 			interrupts = <GIC_SPI 265 IRQ_TYPE_LEVEL_HIGH>;
 
@@ -6168,6 +6171,7 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			iommus = <&apps_smmu 0x60 0>;
 			dma-coherent;
+			msi-parent = <&gic_its 0x60>;
 
 			lanes-per-direction = <2>;
 

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-ufs-mcq-msi-sm8750-kaanapali-322e5d86d61f

Best regards,
--  
Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>


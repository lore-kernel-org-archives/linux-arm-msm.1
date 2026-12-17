Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492940;
	b=SZqGUclBk+7BH8VJ9SjziGfiwYXg1BftEuAqvCZzgxSu8yCdWYDghrh1/yvu/S+aMpPJ
	 Ckkv1RySMSZ+eHiFucHLTqzpJpyT1LKuj8Ji9zh20QFStNJFMguyyFbm+QNueTA8enKbJ
	 IVs7pZc4EqJH4f2OBSVDIyCjvpOYybo0h/CL+X/u9ond/LcTQrchxvSvP3gCRJca9400J
	 gBsS9WYIShhJ6P1zCegnyR5MvMUvi3TR62n9p4eYXKVo/8tvTVuLsNN0/O4oWM6UQZDSh
	 pxwZ4zUPiaKNF/1qWqXPnNJWurRNL+drrGp+54AAhFZvkx4KXJj458D86x81Jrkryrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d+Dn69AF5phT0VTGZuHEtB1vbF1+OUV7QggIT5vKzwI=;
	b=tzehneOYdQUHbwTUo0RSqbVhesuqUKzUX6pw1sJdBcd722bCokZs5Sy+4Lb8hZWeYaRd
	 oFrh6LDgsqoxM4nUENftCOay81w8euGXE9Cg28TfQ1FP8bsMCDY/GsUOGlzL2J1PdSNnw
	 w7z581/V5sMKxvDyJYNAid/jbVbaBrXg33cDHzvKQNX4wFuRpeATw8Ahj0qSn/iCuSBuH
	 9+fY0QV8Q+LdC4Xh7qrVM8+KCpQ+ZOzhv5CxpCq0OhjDC+IWDdGrSKYwS8CuqaCOgk1X0
	 s4NlpWcgGwsAh8zWw7IxyRlsr3KOhvgjj92d6Vr2Lkex/rJevVhMgDjhxLiv/oR9REA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fx8HBbGc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewiradTZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BBB606A331
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 07:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BBB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fx8HBbGc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewiradTZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bOkl4158387
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 07:35:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=d+Dn69AF5phT0VTGZuHEtB
	1vbF1+OUV7QggIT5vKzwI=; b=Fx8HBbGcjnXytheBCZkvvwed2qyRegsSdXpxZH
	axAcQC+vokZXETdpiNFJ+WMe1C0662ALUSIURBffUG3Tyz4c2NB/sl15bnD82oKl
	qdkWAKckM0O1d83Z91+rDq/rSX5gzMNRuauy9YGVyEZ8r6fXADNt4L4a8J/Do6nV
	kiweT8Zhar3aqtcL/gH1x7XzhGUeTVnGD2ANgaSJ0uAxlt98XzGYUVGsfYbOZ2Ts
	e17qSi/FzJ86EBxc1Vl8fQyHscWKjMw8F1OKESknkU3p83mTMxB4XYjIqn0af1vb
	GYHQT3Vd+G4ZDy6aiyjarIux3oeVwHxlHW6p42YjwbsCWdXA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2gr7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 07:35:38 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso365568b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492938; x=1798097738; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d+Dn69AF5phT0VTGZuHEtB1vbF1+OUV7QggIT5vKzwI=;
        b=ewiradTZdsVgKt6izjSd4ylyT99q94o8qepXqpvJY1fjAQFVFwcfCN9pavVyfwQ+o6
         vo+1e8fsSJS4aKrpFV5/7JGp/IHlodtIFiS5eGaS8+upRGWCmpChpLTWOBgbXakaqjjb
         LJ6X0Rx3PnBFpuBm5+gZzeKzeLzZSkHnwknoqEBt2oiHOpf9UPp/hiUloIZ9onBfZ1Bz
         K2lIVJsxAGeJ5wnDuXRAMdfZkOhYyNmciAIxoW65rew1KNdqwlBBAdV4qw997FRx47T+
         TtIPF6v4p1h3+OyZAwhwC+bpafajw7mRSLNvWaiY+dPdht1p8Ww2CSmy2am4hoJAmrl3
         TShQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492938; x=1798097738;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d+Dn69AF5phT0VTGZuHEtB1vbF1+OUV7QggIT5vKzwI=;
        b=zewKjV+he6nup65cMgKld5imdlF8Bci+rTXypnROG39lPBjb3VCaz66A4AJ/debFDc
         Nx2zlTMmyD57OXkiYrWGEPviJ7bTo81qRadIezabkpnts8xduBIE+k23898Wp2ICugRO
         jtYDF8Du+Vx7RmtEF6jfR/RpafZUITNxDEHBFxZ2m4ekN3qZ/SRKbbdXm0qtC7Q0zAEY
         fTuWEwLTEXVexONddr6Qy8CfxM/Kszk93NE/O1/anAhSJbvrisYcwD93fZ5Q4ya4KLkM
         5BSNxVmvDZ7Y6Ihz8g8ms76rRFLnmW7Z7nPik9jWfvREOADNR7FSDPkwwbM9ZMquQGbm
         rROg==
X-Gm-Message-State: AB4q+uHifh0JBr6WRparmWSJGtQYalNpYd9q4/LCFIS6Q8zTid5uSCXr
	gPWNtGJ9XWtI3Xnudy+F5N4ELvHuDBYmu9kzfmi67fa9YTA0T64HSirmgSynPduAmJkEgbDfgKR
	/LNyY0kO1s6V5XPAaaJ1tAiaqa62N2qoHctLRlI1wL2Lr2uO13CS5myxKzhU7UcDQjJLIzw7Z0M
	4u
X-Gm-Gg: AZFdTZcA08hZ9MWKUGlF9vMBrGvnDCymiDGWzDWbFKg5NFIE9GOWfqYmQ/10/FL7yJE
	eFNWpnlW7hON1GYqCFX+4DgSZCFCzGoinReIFOk/Ya66+A5XcvxyZs7u7ie+hPny+v8Fmhd/X7U
	+im5x6YbyXZk/dHxQby6OAAPSazEbbEdPbfcCB9eVC5SQOHJRqK8XmpmT7M5kBZrvk7ho8tJqUZ
	SkYcuJ6ltXLquqDzZNLpuve19rzD+227E2Fbj2IBgCRTdNkCs/Fik2uRlS5oM01Qtmyqs1UZDPg
	Zv+QHm3uvLdtAXtTx7NMGm04WwGCxeoRVovYN0j3BnWxKrl7QiefNkYWB/qOIh6umW6n3vSz5iC
	clxHHI3s7jrFwtI4NJaj/bS8qPH/mAO2Ft70ofg4PUQ2gow4jbKZo8WffwZ49E/K3nsoWYcSA0j
	MBlquIbRsOqezrXL9DwAam
X-Received: by 2002:a17:90a:e7cd:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b96ff7d706mr746652a91.26.1797492938010;
        Wed, 16 Dec 2026 23:35:38 -0800 (PST)
X-Received: by 2002:a17:90a:e7cd:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b96ff7d706mr746638a91.26.1797492937558;
        Wed, 16 Dec 2026 23:35:37 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm28798225ad.25.2026.12.16.23.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:35:37 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:05:30 +0530
Subject: [PATCH] arm64: dts: qcom: sm8750: Add UFS MCQ and MSI support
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
Message-Id: <20261217-ufs-mcq-msi-sm8750-kaanapali-v1-1-70f0c49f65c9@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMGQI2sC/yXMwQ6CMAwA0F8hPduEzTCIv2I81K3Tqpu4CiEh/
 LtTj+/yVlAuwgqHZoXCs6g8c4XZNeCvlC+MEqrBttYZa3qcomLyL0wqqGnouxbvRJlGegjureU
 uDC44E6EWY+Eoy68/nv7W6Xxj//6esG0fIY5/d4AAAAA=
X-Change-ID: 20261217-ufs-mcq-msi-sm8750-kaanapali-322e5d86d61f
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Nitin Rawat <nitin.rawat@oss.qualcomm.com>,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1762;
 i=giri.goriparthi@oss.qualcomm.com; h=from:subject:message-id;
 bh=9hGBSFOMGywWpb5J7CqQrtoPIalzbPTMl1mh3pwCcZY=;
 b=owGbwMvMwCVWK/tGvsrB6SzjabUkhmzlCUerrG3Vezc0H5Q/3b38gHtYsHid30tzdf2MICavU
 xceuzJ0lLIwiHExyIopsuQu3fTO9EBG3q6bfswwc1iZQIYwcHEKwES81jEyvLB0ehu0I6PI9e7+
 nWd9uq4EWc5JKXih1SG/VHz9BO4jZxgZtoTE1yrbW/5JM3ooq79UfWnCZc9fFdxlVs0vq3SO/9R
 gAgA=
X-Developer-Key: i=giri.goriparthi@oss.qualcomm.com; a=openpgp;
 fpr=6DA5B2EE35C0686EBAD94E037D1DEC1F7A4042CD
X-Proofpoint-ORIG-GUID: 54Dhoh7CQ5_FYv15Iv_8E-fjXrlSDEvQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX9EKC+KIXGOsy
 gjYmVPuOkq/S/25yiGXVAlCw0eKswyejzR6hEJ9k5FIgci+lbts4DvD+I0SAiv83849ZKNHMiQl
 oPL/EfDYdDrsnEX4KojDqPwRj97oVU57gVYWKJw0InQ/NNwdH1CcSHghI1uXHbpneFC0A5aA7mD
 9gfKGpf5aaddS+0Qav9XiDRnLtLqO6pdV/9ptb5jrYVvHSeC7oCVZ5aHclDf9CUQ8urowDlKSWe
 UG444Fd+8RCmZeoS8Q74kibepPWLV7F8UcEU2TF0vxEvFL3FgZuL7HkRKbVkglNjSVmVFuTydnD
 oMcEUel9M/AcpIW6gfj7fPQNna392XCUkJOOwg8Mk1jCSI7hyOSMkRUHYRMUvSwoS6kU6Y+lUO4
 DAPvjwtMZhr+FiN7ClKvJ22zp+QCdD0aPvrk7GYghkDW2M1LhOIU8+rWuNqyQ2g0E/Q1kzUacD/
 59N3ubU1iliTy9c3Www==
X-Proofpoint-GUID: 54Dhoh7CQ5_FYv15Iv_8E-fjXrlSDEvQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX8yIh+3WeUV9K
 oR1j10LN3mb95OryttKBsmbynWrpaAeEGn3MhmoqT6ywmNg/Sb9EKF1OYp0caVCF4DSazU7lwpo
 HVH9phVdDN4ESLXqUTROpwCLTi4iJ4E=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b2390ca cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=4Ipm73td55vxhAJ57gcA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170029

Add the Multi-Circular Queue (MCQ) register region and MSI parent
configuration to the UFS host controller node on the SM8750 platform.

The UFS controller on SM8750 supports MCQ mode which requires a second
register region in addition to the standard UFSHC registers.

Additionally, wire up the GIC ITS as the MSI parent for the UFS
controller, enabling MSI-based interrupt delivery for improved performance
over legacy level-triggered interrupts.

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
Enable Multi Circular Queue (MCQ) mode and MSI based interrupt handling for
the UFS host controller on the SM8750 SoC.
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


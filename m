Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559472;
	b=dIRSOOH1v6QCA7sRW1vwGlRrjfJbACi7uG2q3R6O2FGteFqT5S7NvpvvilKlWx2zn6th
	 8dYtBU+GZ8N2oXdrRciYWte9yOkdVKMuVKwINEKcSOpIdy/h+EnxTVlvxFDoA7MGpbuFs
	 LlSyS9r2pUuYA7sn4Nfbu8g+RcZ6G+/YuAjR7EFFbwsHJauedVVWg0/syhlXfxWpEziwm
	 ptlnDE/1YfH9LY8FilelaaN3KbrsfUJucqxNIzgHSr1GAtLE8gCBn18gixBph7hLJoxM9
	 dcnSxS0FY1GAJDIYyIcscn+fcwkr5JyceRddTv23CqNeUJLyJBgHVQHPkR6dm8buKSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559472;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5lTTD5eU289ysppTMbk860YD/MBX6Y/dhAl8mKa0mn0=;
	b=adhMB48UrOwUJi7MKXWBOm5kDrTUr4oCFNyNB7j7KIhwqcn6Sj73zCA6Z7kzUGctliyn
	 +EFEBzrRkZMj4hiqtEj6tfcVra/hrOEhlyOI4sTk8uJDkW4IGR2e/NekEz1EpzcHvmGoL
	 kqyFYDQBxt4vQ5vv9L/dzeJklPAf9d0ijAOOe064C8wXjlX3EIVPA19cryccKNz7ZyXdd
	 976hlTUWcNbB8lyo+eezbVh8PJatZUwze8Mshn7G9cplaIDeZgLiYzqIyZ3YHfvNp9IyW
	 Oq3HIAISHIGUp8nObIow0/ZxgVEeSoD0J7dFBAIeJ3UIrfdCm4yeMsvCs9JC/f+EkAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RmpTSBAB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmfa4tR2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95CE606A335
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E95CE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RmpTSBAB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmfa4tR2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFVakH3551923
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=5lTTD5eU289ysppTMbk860YD/MBX6Y/dhAl
	8mKa0mn0=; b=RmpTSBABC8S3qWuFDpUs4vT+QksVyhogYZ/pq2btPdr+FVSW44P
	qo+n8lFRh3bUvqlIRYfJzWEFnYyoIqZgnb4bT5Dp656A3nvB3+lTqF6jG7UHilDK
	LhOuSTAeVY9caQTLMfM+wsdhn/AdKvoSoPlpx8JmxrFNZPzlysc699aI7xmR5hUj
	JB2xQolfw4KheK36Ta6Z4fuJTsWjsbXnnQgQ9H/P5fesF/Pr4iAdHGOIupsOck9b
	VOQvVnvsaXhxYcusOlihgA7nUFD1rTQJTw6pFKJvEVka2e40eYsge5HQYpmK47+p
	n86PktNyIG9u+GExYtz2FHwhrdg2dfxFNDQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn4nr3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:51:10 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso7969543a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798559470; x=1799164270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5lTTD5eU289ysppTMbk860YD/MBX6Y/dhAl8mKa0mn0=;
        b=dmfa4tR2n1QxWeJK12YswepFSESsawjppk0IMCnR9GUphIHnVTLJrvrHWhd6QlQDZR
         IifkPqJTDUy1dVTrZfTgAG05AsB4uFfS0jm+I3HUKQihYLQ9zOQfvtQghyn4y/lO4sJH
         JFHH74Ioc5+Jd+H5Y0kfugtn3eisT8tN+9B9Q8atDcnxoywjY0Sy4/ie3YIkw9U9syMQ
         Ze3MNrLpNQRi7XxSvsh4wHBBAgP42lhRB2/AsynOanmEUovK/8aklUiGJJ+nvhkEmq+g
         qsF8cJMgI1UXI1nSGqFdJXqjF+/L90EUZELg1Bzgr9rGOk8kHBExz+xyfWX2jtpkgaaq
         AZ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559470; x=1799164270;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5lTTD5eU289ysppTMbk860YD/MBX6Y/dhAl8mKa0mn0=;
        b=npL+nAxLWnQn3bRlf/UZgZ2ntGzPrD5u8NUtomIqTdrImY5KoD2KVWTBAv+Nxvzbka
         mXlLXpcPh+GtDrswFemdoAL18xD1+COipMJaG0y5BE181xU70PNMiOrD/zRveb5R14T7
         +AX1yus9Li8EcdUoKwcJpaXcVisAxlzVsstvuLqArxjtLwXh/TdWIYeYfQKVIEbXljHj
         1t7n6lp5qlSERKaLV3+MWlftnZ8jcjo7oqW2DIIvfdcIyiNbSRaNLYe2vsWRGhgnd1ZQ
         LdQXHp2RaoTqKaLs9HkTvWHvdAoWdBR/vldahapIWM9nW3E5wY1pgRog7ky1ytnND7WO
         KqSw==
X-Gm-Message-State: AB4q+uGcxTdCHcwJlSOqHMvZv34fobzHSqj3R+PtMpQSQ9VSlJoDzumo
	jen6b5fRRbMmp2CdozDuMb4+NufYW9Q8aSYZtR1alJNmHgv6W1mnnoVvggxZGWu4mwH6ngZLc9B
	19oiTJEC1/UxyjprgOTGo1RV8wNK49D/b7y6YaWQnpewhWlmopkxEXE0jLIO89XXJx/34kI3N8A
	u/
X-Gm-Gg: AZFdTZdNwSth/fv7uMZI0sqyQyh+HKIK+yL46LhDvj/S2UGK93KuWcykFTJCvQ8djOw
	35Mc8Ko9izwva9zj2+soQNzvN/wDRBJ3T9a9j7wB+GXt67JaqwUe18+ph6TrKB4j8TM9J0sVjoJ
	NT0MENWJWncqVqAeJrNVK8ogGoz7FYBHT380/tKzPR+nrycwHX5UXXIEMw91ba74ycaTxtL32Ol
	TgfD5IYrVfnys6XxP1N6qDGEOyvjoD6QetD+uVxJLrQ6i7rZI4rcUPgTYDn2lHN4YLAtsn5YIEo
	aYG+kP733L/MyYQpMsISS85zjfHklMxpkKNtNfCleun7sr2TEWRmcQrJ5dvWKqLNEVbc0jO01sU
	zV54vU+xCShPxE/tQG4nNmLbLws/s9mW1HngO18jfMLjpw5o7APrFWM/q4zMbkffH1E4/ZI/Uq4
	tLqJInq4k5JArfv60=
X-Received: by 2002:a17:90b:554c:b0:3bb:8531:46d3 with SMTP id 98e67ed59e1d1-3bbbb7c5551mr19021869a91.41.1798559469771;
        Tue, 29 Dec 2026 07:51:09 -0800 (PST)
X-Received: by 2002:a17:90b:554c:b0:3bb:8531:46d3 with SMTP id 98e67ed59e1d1-3bbbb7c5551mr19021854a91.41.1798559469348;
        Tue, 29 Dec 2026 07:51:09 -0800 (PST)
Received: from hu-rdwivedi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcbda8ac21sm2253233a91.1.2026.12.29.07.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:51:09 -0800 (PST)
From: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
To: andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: hawi: Enable MCQ support for UFS controller
Date: Tue, 29 Dec 2026 21:20:26 +0530
Message-Id: <20261229155026.3499170-1-ram.dwivedi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-GUID: 8HATrvAHiOuQKh8OAOt0Hmv0IKR5R0I5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MyBTYWx0ZWRfX4e35nTYUDCcI
 X89Wltfqsz+n3AChBm3oRTOWrXJojAck0surf8YeM1BvEr1pgRtMQvEj3sCiFScayXumYSUGsU9
 iq8drYUVXtnuk3E9AxSMacvTfP+tUBA=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b33d6ee cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=HDk260Wb4rFpSbbHiq0A:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 8HATrvAHiOuQKh8OAOt0Hmv0IKR5R0I5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MyBTYWx0ZWRfX4frB3lKn0mBL
 4ybfuvCR8d4IDPF8D6ZgEq6x3LLgW9ioA8M3amUNdd2xTnkx+J93rRKvcgs9hxzPZIYshcpcxhD
 wjS7o7xZmviIUrluKirb9ZFssQixqfBPzUaXqMOqJYq1U5UAxUnoP80h6ZolWlxcXba40I/6Xtp
 YN66hRC+c2+5G907UJnAncy9eXiZi0vmAVoeZGHj7S39/c1oL9odrOv+V42PK5etHQeQkq/BAx7
 gdJpgusqY2D3ZH8a6U4c8wgQBr6mml23zaWs0mufAvQiEY+gwMjvxGlUps8vLuLRJ9aN0UJnjAu
 qH7Bfx5q8H797nOPyRbLHguWIFtkbAHax4o61ILKo8Q7UmECMgPXZ59WskoWLuWw1OfgtK12umu
 +L98ds9KOpnmmY5WbCSovahstP3AzyXXj1ReKETrurwah+FTZB5J70WYjrs/vHnefvE1lgXAQco
 p2rYuNACX3PCmeIqy5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290063

Enable Multi-Circular Queue (MCQ) support for the UFS host controller
on the Qualcomm Hawi platform by updating the device tree node. This
includes adding a new register region for MCQ and specifying the MSI
parent required for MCQ operation.

Signed-off-by: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..66bf6123c5d3 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -3333,7 +3333,10 @@ ufs_mem_hc: ufshc@1d84000 {
 			compatible = "qcom,hawi-ufshc",
 				     "qcom,ufshc",
 				     "jedec,ufs-2.0";
-			reg = <0x0 0x01d84000 0x0 0x3000>;
+			reg = <0x0 0x01d84000 0x0 0x3000>,
+			      <0x0 0x01da0000 0x0 0x15000>;
+			reg-names = "std",
+				    "mcq";
 
 			interrupts = <GIC_ESPI 329 IRQ_TYPE_LEVEL_HIGH>;
 
@@ -3373,6 +3376,8 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			iommus = <&apps_smmu 0x60 0x0>;
 			dma-coherent;
 
+			msi-parent = <&gic_its 0x60>;
+
 			lanes-per-direction = <2>;
 			limit-hs-gear = <5>;
 
-- 
2.34.1


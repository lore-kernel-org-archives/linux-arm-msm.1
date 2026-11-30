Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015453;
	b=PHe1//F839WhDKPeMMJYXnSbPyY+RTCAS8IX/F5TWJEOc1aq+ok+jF67gFaoI2gE4+JD
	 Jmleuq9Xvk83mRxQ62P6XNfZnWJ+bhny1bTxovSvLKi8dOIH7wt1ckcjUtXyua3xMUBe+
	 J1KKygzrUEn35RQkVr9QGBR5hHPw5KlDSfoKfpWTxlfQK1ND7kXR7rnTEG5PWar2fhO6O
	 8H9bJvL6WbNtqvPkcsG+Mvb6Va2JmJ6WwhvUtR/0/QvZ50Kk5cOJfj9khv5sVhLsBq/JX
	 yg4QhkKYX65oBVFHQddqvLqE+Qf9m3nVc/rlFgpEWQ4q2lw+a5HVvbHNNbMjHSDp+LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oBHquJrvyJAj7GPeon+WadbDBHPCDavrw0wYQta8BB0=;
	b=yXjTL2Tp9ONEPRqLAr2dQ7nNyyBQifSrWuhOX7bWd0UWjyKf0r3RCiTGBIDdajTkNwFc
	 P/e/25fMWTY68xJ2AOonhgLVihJvlC3pVHRQkG0O98G0XewytWzDu0/OLCKMyqHq+oNww
	 nrVV8hu2r6Rdi/qXHDY97jvkbUp+YoYhUPNCAEtDoHuD/zoc8DM6L/xI1Fx5ChvtaM1n/
	 ti1yP0lOYQ2yLKLcHMQ95IWVK7aQAot8OKZT3lp3MaUpEFQ0uE1w7Lbvp2zS2W/Py4S/k
	 fAUrZqSp60EDg5Pbay1Wnm5+mZjZmbTON9L7VnAPZSijyILSWbTXpAjv3+OLQqZPqsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+yOGZWS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gE+AhHB4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3047F606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3047F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+yOGZWS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gE+AhHB4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0kaTV866295
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:10:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=oBHquJrvyJAj7GPeon+Wad
	bDBHPCDavrw0wYQta8BB0=; b=R+yOGZWSdmm9B0KvmcPSMvA3qFIKan8q4fhjzf
	KiiETre1GPAgLNeotb8dD7BWtrNBdz3pX/hryVh2c7SPHiTwF6+3cY5r6htp43UZ
	Oyku6pZbnw5EfX7DjnhVbgIsxjJajaL1/JcjaYhrDWxsuBHy0AvI7ybgnOd1bjIK
	CYVemEwqJp0Typ70VZqZbGBH0NpiW1cXctpS2ZBh+JrUTnIl/SueDIiluimExE71
	UXZ2aQTeky3D4LZFH4wi04GrcMMLB7JZnfN61336m7pobwBFxXOceVkEzOnfjJ8l
	D0uC+SpdtYiQ+Abs95ed9kKfECdts93CACXMhjAzGFCwekdw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7p9gmtb5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:10:51 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cddf142187aso5212597a12.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 21:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796015450; x=1796620250; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oBHquJrvyJAj7GPeon+WadbDBHPCDavrw0wYQta8BB0=;
        b=gE+AhHB4Z8j4lBJPoOFKf7OMDND+ba4MYuKH4hJsFI4XNZFJshR170ezr2ZNBPkY5s
         KhNh2/Qw9M6WucRfcmyAolbmz04N5Rf/rtWfNy4Je6RodEPSVG2aFQOAHcLphC2LZeM1
         jzZK86+25qZF3bB2gx3iMztggMYalp5u/AJYqafUgKAQAxekysRBdzLKVB4rBTHFVV5q
         +HK5ZXrzxntOsnYF666CNTdALgh6Ar3TARez8N1ZMc4BnjQsC6IjxGHrfbFvgEK7R6J1
         PRWixyJk7Dzlq0/wBri+4ZJgUvSmEZxTGYSmKSdgMym3huHcZTDi47BEmz6jDr50UoIO
         mrMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015450; x=1796620250;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oBHquJrvyJAj7GPeon+WadbDBHPCDavrw0wYQta8BB0=;
        b=B/r5QwqBH65/ykyPKXFEglj9shOGFI+cxlYrgOYFAAruiTdwifE/VgyRjI4EhL9jNX
         g2fLkh6ZrNkfAkiKjFPnZoYdDqbA6bbkXcJMWzh73KasA7sKerNrhUYsrFsfAtm5iaeS
         YmvLHtjbNv1RWsUmI8VfppkJENlRyEsZ7lDBmOGNKnKUudjm4pOhfxNkyucLqY6zgVV5
         wTOpUoTV7pdSA5Leb4Ug5iVrQnJuOhvpLL13l1bdq1SIrTqHfmckUajSABvAjRky85OR
         ienvjadSCL9YxgNukiVwq7GwzPfBRV/kqfAwqJ32bekbmGguKqrfOFKSiUjxTq0SwpDS
         RO7g==
X-Gm-Message-State: APuU4Z8TKx7Gtf8IqyAlLF3zAQmlEsW6gVcGZdZ1+4J9RBdaMacpXvLt
	CqLlAeev7aVY4WDMYp87FRrRufToIXalV/CQDTtHMTPGs2vCViEACiV7qlrmEDCExw9MMa6BbNI
	yGLXqJCJd90khKK++6FztRVKGLpgRp2SyZvyZonvCihN7AsuE5FPkCyEQe0DBu47+s3Yo
X-Gm-Gg: AZFdTZf6aLWCebwso5HSqcxZgg5nV39hPW2bTbXV7lv6XpuNHXjKRv1hNyXKkyU/IDg
	sz0tKDoMG0xtRzx4qri06ZBz3GV9PFmpZS9lKmuzvRC1sPPkyemu5RBR3NFxdRrlYcaLN1AQYlk
	BewDoc/APnzN2b2cgvipuTtY7k5SckhMg3kz0tuTSD4n2ylo+KizIyDRF2AotitXniU+RZeKfmF
	WBhzjTnu9oVJ//4AiLXbBK4S8h6K4LR8BrKcTBRh5Ianc6qHD65F3EIFHJ5vAHluMfguIHqQsS3
	NjcXt1i21/U8veGqG4OoR92x6ACvXKdEc9aY0Qi1I4MvcrZ9vehS/bzlCf8t4w2KZF1RBDtIMB4
	/ZUbiZnnY2bxUYpHZTb8ol0Z/ZWM5APaN2tsGx1Rv9jiICAvegnv3m3X/dnx+Va15vsv/5W+awX
	BiGg2+Ck2n
X-Received: by 2002:a17:90b:2701:b0:3b0:dbc5:c56b with SMTP id 98e67ed59e1d1-3b41c7d5cbbmr26790624a91.6.1796015450024;
        Sun, 29 Nov 2026 21:10:50 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3b0:dbc5:c56b with SMTP id 98e67ed59e1d1-3b41c7d5cbbmr26790606a91.6.1796015449550;
        Sun, 29 Nov 2026 21:10:49 -0800 (PST)
Received: from hu-nmalempa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm53467005a91.15.2026.11.29.21.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:10:49 -0800 (PST)
From: Navya Malempati <navya.malempati@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:40:26 +0530
Subject: [PATCH v2] arm64: dts: qcom: nord: Add RPMh sleep stats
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
Message-Id: <20261130-nord_stats_node-v2-1-2ed355718ad7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAEEFDWsC/2WNQQ6CMBREr0L+2hJbFdCV9zCEtPQjNdJqfyEa0
 rtbMK7cTPKSmTczEHqDBKdsBo+TIeNsArHJoO2lvSIzOjGIrSg4FyWzzuuGggzUWKeRCSx3eCi
 Pqir2kFYPj515rcZL/WUa1Q3bsGiWRm8oOP9eLye+9H726s8+ccaZ6rhQmstOK3F2RPlzlPfWD
 UOeAuoY4wcK7+LtxwAAAA==
X-Change-ID: 20261127-nord_stats_node-2e73e579b864
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Navya Malempati <navya.malempati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796015445; l=1513;
 i=navya.malempati@oss.qualcomm.com; s=20260423; h=from:subject:message-id;
 bh=nhzJyhC8z08uNEac5fwcpogSHfrN0Wb/jrNpWRdM9Y4=;
 b=7k9Mww2afLnrQsHst6FWfPPy25tHlsqKfB7a3+nIch0erX2IbtoKAGG4i8WEhO9hZz1b/71xo
 mlKvzWbbx7XCINHDq8QM0ai2/9j0NxTsa6iWAZgJFmNKDO4mTLlPOqN
X-Developer-Key: i=navya.malempati@oss.qualcomm.com; a=ed25519;
 pk=XWkaQ4rYqw3tflaJ4YH+9iUHSq1kn9eQh+CAbSvNrdI=
X-Authority-Analysis: v=2.4 cv=BuYIUoX5 c=1 sm=1 tr=0 ts=6b0d055b cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Ko-DsIbxJ2iw6W0qnwYA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfXytNWvP5c3GOj
 asASkUdKWDpiX1xdvIyjG2vXSxelFTIEWgihUpvnkZ1NA6w13vVwEBq10gCSYkT/A3yEt7yc+HJ
 G2g+1r/waRASZU6QZ/ty1Bla2qjRCs4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfXy9CRpyj1FM6h
 4LUV9DAOcYHMMXhL/TLxxMk6O+KY5XvHIfKvxuGevxuduoqKZYeM/8KluHOzvSYcMtoMC4nZO5i
 tgSi55oZejG8jiQPg/Pqj37b/IZEwdB6dMP3lI3bP4M8b3byZSSWO1ZdE1peYWzWLT30nJ8GgBe
 xbDs0Rj4umYFjDUcWSEvUNVqRaiHszruEEXcHAVCCcEUVojw+373KblNVr3Mn6Sll+xwIkIzqGd
 5tN+Jp5AVz5vqeRoqhsmSzsTRTwjMtZajPkjw5tGNHLQweVd2JQ6CDei/m3iHcBu+ruqHhwybEW
 Iy6rbQBzfRs6E655+g2y48nTEYnKJw/KkybyHg4Eum2uAZc0ANRWz75XpC5t8kq972pl78YSb6r
 THqTfZNyaDbRFgsohSjQ65pG4ACxsUfQFtQx/Bkm56C97/TFaVUegV+NxGFn1PINQcVt0iJOPGZ
 AFogRgIXedH1IoiCq6w==
X-Proofpoint-ORIG-GUID: 0B1mdmh6lyciVJC1RSnVls3yohVHk6hS
X-Proofpoint-GUID: 0B1mdmh6lyciVJC1RSnVls3yohVHk6hS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300020

Add RPMh stats to read low power statistics for various subsystem
and SoC sleep modes.

Signed-off-by: Navya Malempati <navya.malempati@oss.qualcomm.com>
---
Changes in v2:
- add the stats node in nord.dtsi as this change is not variant specific.
- remove the stats node from the nord-embedded.dtsi.
- Link to v1: https://patch.msgid.link/20261128-nord_stats_node-v1-1-bf12bd1afdb2@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 56778dd444e4..c4100208bde6 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2386,6 +2386,11 @@ pdc: interrupt-controller@b220000 {
 			interrupt-controller;
 		};
 
+		sram@c30f000 {
+			compatible = "qcom,rpmh-stats";
+			reg = <0x0 0x0c30f000 0x0 0x400>;
+		};
+
 		tsens0: thermal-sensor@c22c000 {
 			compatible = "qcom,nord-tsens",
 				     "qcom,tsens-v2";

---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261127-nord_stats_node-2e73e579b864

Best regards,
--  
Navya Malempati <navya.malempati@oss.qualcomm.com>


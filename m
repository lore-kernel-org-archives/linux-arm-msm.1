Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720591;
	b=xx4MGkR32oaIMxU2bbWNL8/kjOoWFbajw7ISUc4tWuB6Z9HlfTYBcXFMQ33kGTWWAmhV
	 IpyqCIloPzIa/c5IeJ3eNDBT2+pHY8UPV/+srAY2ox0Nl7F1wx/01IfwwecaddGfWjpHs
	 ImgXBbdOgOoQCRNibcpTQM8cXFRl7EuhVpoPMlyEHbkV/xOVvEzhJBS1eG2QoCDIifOFX
	 F2N+y+RKP5UbDR8ynrv4ASrB3Q9e5/zeoKl6L7jD95YVJchWxsBVoUVdR0Hp9F0xWB1AE
	 VDsOzM2EVWVHdTPyEvR63yCCQe21tksdoXXrTtiQargikXIPQlQwb/JjZXxqRwpHvPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AT1WUoeUMtcOEjqWG31+hZqNG9aKHe1B6VLCBWzeOPA=;
	b=Z56CCjZ1XA4zS4Wb8a32MRG0AtBU6HmSFvW0N8wc4a+joxUtOomCcwW7Mx0DDpYm/VBV
	 uTB5pSQLEd6Hkz69BsVbTae2pKD/WvFuJjL+EZO67yVfH4gc7tx9GRHHPO+rSuPsJXFRx
	 9AF94qGj0CGryop9P4kPhppC+cJ7nwCOmUC1ofUHO4fBJIeL/he4JUCTDzGzGP9Ezb5wz
	 njM25V+nyUwRFd6TaHDZsbSDg9AU3pJGILBCvtY5i0S4g2eNf47E4FwxVEtiUjcLCbJh2
	 tIjsV6TwnoBPtEL/JMEv6wPU+IZez1dQ9RkvbfiirT/6YavuqUg1mSwTypYMFDyf1nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpddG3jn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eW0kEtNi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE5B606A333
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 09:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE5B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpddG3jn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eW0kEtNi
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886r8R1745606
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 09:03:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=AT1WUoeUMtcOEjqWG31+hZ
	qNG9aKHe1B6VLCBWzeOPA=; b=dpddG3jndKrZXTQlwhkQh77gEo5qab36yavvCu
	k+Igr51BVt/RwBytjyh0GqJDow0tqvoIisly0f/5k7fXuIIWgHLwsO2e22FAeViL
	WZ32aUZK4txzMvYNyYSktFU3Rb0qJJOgm2fvpi7F+Zc5eTjOtwCz79Aot+vp7Cf7
	CzJLZEKkq5KIjhjkARyRCSMCwX15QreGBBkpudlk7vgu5I6pc6Z5/S49jYIAHoym
	16Bmnopyh7yV36rE5cMPms+lbwwEaySfdcYE/4U6kI+Y5a/1dWSzNY4R5Fm+mYHs
	FpAfddaS1qUsq9cAXGuQha/RyJX8wbjkOXr3OqPT0HTBmmVg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3er704-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 09:03:09 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso1883153b3a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720588; x=1797325388; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AT1WUoeUMtcOEjqWG31+hZqNG9aKHe1B6VLCBWzeOPA=;
        b=eW0kEtNiru1KnIkO0zyaRKEtHYne7nYNkKSY80b8YUNixL/aKfbNFJkgGV0a9NpXJ9
         XdyZAAdEARZAtEc/sFXbRWd0Xv9+lnu2AjE0FYGiJUQm9r+6U49nQDMSfe+1qd4Y7ENi
         HopqSzx8euRm0ND1ZJOFlYVvEVlWh+/7OMD+R40I4LewzFYv80oRiLyrVGeOxPo+x+Tk
         mCoT/nxxxbWrPm0MBuMLniQVzGNGGWK+PEkqy74Bu3FONwNiB0mLUvxcfMSxOAek/bdq
         Fyg+vZjEVbla80WSQ5GxrekFpMq7cMrBP9yri7wvi+6/+zsZ8Xq8ZPq40V4p1SQM1ZlF
         tJYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720588; x=1797325388;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AT1WUoeUMtcOEjqWG31+hZqNG9aKHe1B6VLCBWzeOPA=;
        b=tCKestani9tvqmo6DQe909mxHiqaG304R/ZzKRbUOjVJQ2iDxVZ8uvezrCjQ1uq+o6
         eSHliIffrUZpF85fPPyLP1Zjz9pUoGa7lKeJhhzVi8d+z4iCjjp2Y5Pt32tWnyMBMjYS
         ViSeTX1owH3j1Mgp/u4qt6bFFuDRI+YXmodCq7fzNf0ikfhmP96ynV1tzy0Gf7BztIiM
         AJgHy14826d83/M8ZRi1wX3H0z8guGVSaDwN2UNT7K6JFnWgcJPGDH+GgwUHZ+kS5AlR
         Ls1LBl39Hk/XjhShL7u5zg5aQyPkYa0p3TMmV/7Az2sClLpcYkscqLf6Uhyr/52o3S1j
         QfSw==
X-Gm-Message-State: APuU4Z9yApDEfRuyRwAxQr+/5PYM9TXdCeI2ft5eb5gF9u7UmcxtW7cQ
	Ay7pvlBQuZtH2PuzpINdcjnTuu/cHCBl0UWDFs2UaWp80pnlcp730KPk4ZHzZqqkkScjB1BC7lp
	3Cd9tPxnfF7eTjHCmvXNrqEUDnHWsdGdQjlNjkZUHlHVf5mP29lx55A1OHs0gC7ptu+vH
X-Gm-Gg: AZFdTZcehrFNYE9lwOGHajnoqMFz+idvvKeDPGv/2oVuXAf7PiiZRCXZ7bXg/yRxlA/
	MoAsTt2LeXyIq70QY4N6LGf+72vbBskIu5abNjeKN0trP0N+O4em6YMy+9MyZoI0zojGFMEP0ET
	z439BXEOefv8mE9NhIXJhDq5EGxBZz6StD1x3cWZqqH/AWZSL7/OkFbjxaJ3USFhXj2Hv4aZ19Y
	mpYnXWewwiT/Jz23h1icjpRIuEo4MQOGgK3gdFzEzxTY5jcfHHLnQKsTSiOxxNfH5RVjihyEh0V
	k7qIv7wBAWJERTD7egHne4QB917nRXpkhkjcX42yITJzekmIJT7p9Tf0OVcc0BAEDBSs3PTbPxV
	aZN0Gy/+9g5DVDjjCjJdF/3IiCoRzzhz8/volZj5ruTJP6S5vsJ6yTCDTmsO+qd63tfg/umgjTo
	pfLxr5
X-Received: by 2002:a05:6a00:174c:b0:8e1:9359:d4bf with SMTP id d2e1a72fcca58-8e19359dfd5mr5135882b3a.51.1796720587783;
        Tue, 08 Dec 2026 01:03:07 -0800 (PST)
X-Received: by 2002:a05:6a00:174c:b0:8e1:9359:d4bf with SMTP id d2e1a72fcca58-8e19359dfd5mr5135843b3a.51.1796720587326;
        Tue, 08 Dec 2026 01:03:07 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm622260b3a.41.2026.12.08.01.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:03:07 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v3 0/6] Add CCI and CAMSS support for Glymur
Date: Tue, 08 Dec 2026 14:32:58 +0530
Message-Id: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMLHF2sC/33NQQqDMBAF0KtI1o0kUaPtqvcoRWwcNWBMzahUx
 Ls3Wmg30s3A/zDvLwTBaUByCRbiYNKobedDdAqIaoquBqpLn4lgQrIzS2ndzmZ0uSoMYl4OSFP
 BWSIUy+JMEv/2dFDp107e7p/soB+9PPzKRuNg3bzPTnxr/yxMnDIqlVBQJlAk1flqEcN+LFplj
 Qn9IZs5ia/DGU8OHOEdSB+8ilnEY1kdOOu6vgGeBoHiFAEAAA==
X-Change-ID: 20260907-glymur_camss_dts-721052c08486
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720581; l=3936;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=CVksk58QRGyPJS2FgKFzGCYEIpQIIkzF/D+Ln7uB8oc=;
 b=ynw6jyPnQBLJbK0sFoYCBUvU4kKYJgLOn/L9S3xPtd4aSkiQICZwujW/SlXQe4LofajCllKaT
 lDLGiILNTJGDSIpJtJIh9/MENB5Aaf/bRZ3NMsrcBWAZgi3Z0N0VgZq
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: nKYjMjTBPnBRnZvAgqmV8ehMV7ppzULb
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17c7cd cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PBrHX4ptYxmgKFWaDZIA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXxQ79rFPKci0G
 GSSn9U1psmK8GWy8o777gqf4UCvmtHUE1CFKdS2Wqwxf+J46kK93T/73Izzo/S6EFpiwyv7Ysvc
 hHbDH8UdO4Mda40Ly2jwLrcQ/QrnK8M=
X-Proofpoint-ORIG-GUID: nKYjMjTBPnBRnZvAgqmV8ehMV7ppzULb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXyXU6bIC2dc8s
 EAzndrAt6zBjq1JmHBsu+chzETgBsFGfIOFbQPfvkb6jND2WSeWicBH0A05aHtdiTunYm2vIy6I
 PqtefeNy0OPjSuG7/ylbWPoOoNxdM8FqYDTc9yxSXDw+hOxcLLmwq+QwpB1JNVIQYDB5TDW7kjU
 2kpvszDUYETuCNPH39RTdkt9QiiolZ2uu6lKaDB9crmJIhar0I0n1VVvS02ahF0Nn+vd0pakVqv
 6QvF48EOdIIk4msX8YU8fUcI2grTTlt5oyzUidn6yPH0FgXyAfa4TQbZ503YXEHDbyEPCTjuyAR
 Qim0nA5mZkLpkB0EKL4jASpUMrWC5SfTTMxBiIT50vEEs9LfZg5MUOjMZjLSdoBj3a3tbKCoW7W
 cPxAq0oxKktcM77njRjI3eNN1b/g+0zBFB9I0CtjLllptxbDoa0aIE7b1nAjz2zdHzURxcKiYtr
 Vc965MGfszqMbNIdjLQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

This series adds the camera device tree support for the Qualcomm
Glymur SoC and enables it on the Glymur CRD board, which adds CCI
support and enables the OV08X40 sensor via CSIPHY4.

This series has been tested using the following commands with OV08X40 sensor.
- media-ctl --reset
- media-ctl -d /dev/media0 -V '"ov08x40 6-0036":0[fmt:SGRBG10_1X10/3856x2416 field:none]'
- media-ctl -d /dev/media0 -V '"msm_csiphy4":0[fmt:SGRBG10_1X10/3856x2416]'
- media-ctl -d /dev/media0 -V '"msm_csid0":0[fmt:SGRBG10_1X10/3856x2416]'
- media-ctl -d /dev/media0 -V '"msm_vfe0_rdi0":0[fmt:SGRBG10_1X10/3856x2416]'
- media-ctl -d /dev/media0 -l '"msm_csiphy4":1->"msm_csid0":0[1]'
- media-ctl -d /dev/media0 -l '"msm_csid0":1->"msm_vfe0_rdi0":0[1]'
- yavta -B capture-mplane -c -I -n 5 -f SGRBG10P -s 3856x2416 -F /dev/video0

Tested on a Glymur CRD, Mahua CRD and Kalambo CRD, where CCI1 I2C1 connect
the OV08X40 RGB sensor on CSIPHY4.

Fixes related to to use linear graph ports 0-2 by replacing port@3 with port@2
for the third CSI2 PHY connection merged to linux-next.
The matching Glymur driver data maps port@2 to hardware PHY id 4.
Link: https://lore.kernel.org/all/20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com/

Current series Depends-on: https://lore.kernel.org/all/20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com/

---
Changes in v3:
- Rebase on next-20261207; Resolved conflicts
- Fix the CSIPHY4 endpoint port index to match the CAMSS port layout.
- Drop Reviewed-by tag from patch 1 and 3.
- Fix compilation: Update the CSIPHY regulator phandle reference from vreg_l1f_e1_0p82 to vreg_l1f1.
- Drop the unnecessary clock-lanes property from the CSIPHY4 input endpoint.
- Increase camera MCLK drive strength from 2 mA to 6 mA to avoid probe
  failures on Kalambo CRD and banding issues on Glymur A16 when the
  microphone is on - Jesse
- Switch default CCI pin bias configuration from pull-up to bias-disable.
- Link to v2: https://lore.kernel.org/r/20261015-glymur_camss_dts-v2-0-e7b1f403146f@oss.qualcomm.com

Changes in v2:
- Glymur CAMSS dt-bindings and driver merged into linux-next.
- Rebased on next-20261014
- Nodes without a unit address should be sorted alphabetically - Konrad
- CAMSS node need to be sorted based on address - Konrad
- Moved operating-points-v2 to before status - Konrad
- Collect RB's and Tested-By tags from Konrad, Abel
- Link to v1: https://lore.kernel.org/r/20260907-glymur_camss_dts-v1-0-6c2ced5ea5f9@oss.qualcomm.com

Chnages in v1:
Internally reviewed by Konrad Dybcio:
1. [patch 1] Remove stray blank line above CAMSS node; keep blank line
   between last property and first subnode
2. [patch 2] Use preferred phandle list format for CCI: foo = <&bar>, <&xyz>
3. [patch 4] Replace qcom,pm8008 with correct qcom,pm8010-i2c compatible;
4. [patch 5] Move csiphy4 port@0 endpoint to SoC DTSI; reference by
   label in board DTSI
5. [patch 5] Reference camss_csiphy4_ep by label instead of redefining inline.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

---
Jishnu Prakash (1):
      arm64: dts: qcom: glymur-crd: Add PM8010 camera PMIC

Nihal Kumar Gupta (5):
      arm64: dts: qcom: glymur: Add CAMSS and CSIPHY nodes for Glymur
      arm64: dts: qcom: glymur: Add CCI definitions for Glymur
      arm64: dts: qcom: glymur: Add camera MCLK pinctrl
      arm64: dts: qcom: glymur-crd: Add ov08x40 RGB sensor on CSIPHY4
      arm64: defconfig: Enable OV08X40 camera sensor driver

 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 138 ++++++++
 arch/arm64/boot/dts/qcom/glymur.dtsi     | 557 +++++++++++++++++++++++++++++++
 arch/arm64/configs/defconfig             |   1 +
 3 files changed, 696 insertions(+)
---
base-commit: 97fd80e72107eb4fe55237750ebfd8de478e6b2e
change-id: 20260907-glymur_camss_dts-721052c08486

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>


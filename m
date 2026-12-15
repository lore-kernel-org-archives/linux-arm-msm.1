Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340673;
	b=k0Dl+XeNaRKkZDD9sK/5L0/LLO3pArHRNSkJqpWLHLilF5puhgqwXGbtV6QFsGcaiK2q
	 kKUExT8x2B4Qzyo161QWKAPeBypNZXKUHTkEpTQvX090qKeeM5Z3MrEL1bk/c4MPduzF3
	 hcoLQ0AyYeDPpbxCLtRx7WSkrfWCgcfRxHDYexyzxhhb10brY05EMn+sDApU8A0IA08D4
	 9Tz/7oLEGhMsVENEJ6ruZdDv2GNGFuLR2mMnqWJpLvqFDjOrlkZxY3QZ1zx3xyKNoz1dQ
	 93Xg+X6nhajV7jBHMqbSlFwpOD4OgYZ2NkWYFrJVGSVzHjoqZ7JvtyMZ4XT7GfxArnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340673;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QJnxGBI9Q273SFDhcoMM72uw4OVFSdrn0BhUAmNKfUU=;
	b=nnLBkSAslURudm7QsJ1O1KbYenZI9Pjq9GCmkggISu8fFzf6xkcXugvwHG+up68ZryTx
	 vSg/2W33KiRtPs6XvsdD/dAsjp6xtepNrmUucdF5biuchuZdPGp+gL0AIyX0QxeBH0/IN
	 56PRlRcXx6jAXgKsZA4L2tAQVfh9dhP9mCU3azSvj7nJwDyVplsz5WHx0RVhJSoCcYkeD
	 JY/juaWa93eTOvZos7BnPTtvhMixFXjboyShte6/tnwtUsRKNaXvCHe96ZAV41kSgodUn
	 knKstA4/OxyeXLUvEQdz2iF9p/ZzWb5+RsQMIr0NHGvncrJbRKYpauoIZJt1LKV2jJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1LpKmVQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Opt/OZin";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680B4606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 680B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1LpKmVQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Opt/OZin
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1rpE3493746
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:17:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QJnxGBI9Q273SFDhcoMM72
	uw4OVFSdrn0BhUAmNKfUU=; b=m1LpKmVQ/vXh5DLHVMEoRsKJquAcmqHzJbdOGN
	O30yakD1L8/xXRPtTv3dfns/xnS4lv9IgQirPGzyHosreEv74zuSuIYdLlTfmkli
	WjnO00lw1tKG0fzlNvMGpjoK7Diq914NrQzupWP4k2euNxuh6fH6ioBJ/Y7d+Dom
	vYfeg+mrPioUei3N7/1eFKTOhop2YZVT+mYn1/alIRabuDMntFLKLh6uu/mBbOzL
	oOxBPh8xQ5RE8bDGWtgYEsYLCJh/4dp9vQsMiZuUNKok5fQCMRht8eYUN/OQjZbE
	fmude8ehLyA3y4pgehJh0kQFj8b1LOT9h3xyQ5Ny/ICSQF1Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaak4x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:17:52 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a489564e1so332440eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797340672; x=1797945472; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QJnxGBI9Q273SFDhcoMM72uw4OVFSdrn0BhUAmNKfUU=;
        b=Opt/OZinImPxrFIVlb0SNZAxT2RZCKxTu+BkcUUszrp1GWrZy8x2+IM2MkWwPnbyFa
         h9AWhPUh3pT6keOmVGZOBYnsHVd0ktDVz1joatAd5owpjZYop5whyRgE1uI2bg7AmeZE
         Vi6b7OiblT4yV6f8B+XQ59a5kI+IZwMC2eHINLPm0+9WY5nER81xcx0jI/dKsWJMqOnd
         xymmVgCwP2qz3wvooBhLIRCV8KcSkj8Tizfh3rmcdfpuRIeEFskMQ3PHKeI8fb3n59TO
         9uxGfNtTrapGQQNHgexzM9PN+VumzOKQfa8dZc1N6FLtXBGTdQ7hyQsHb+e/SOy0BzfN
         AbPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340672; x=1797945472;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QJnxGBI9Q273SFDhcoMM72uw4OVFSdrn0BhUAmNKfUU=;
        b=p9oQIqHjfj5cx3HoH9aXsiQdrNDvYiu7llz3CIBU6s+Fl1RzXvsIBGlYXbGy/NAbhe
         y0kxWcAxBvWJZzHytqTuz3KYpKF2C+FxDNRoWCfVBI8AM6IgoLEZmgO179SYdAlK77Ev
         y7MEhVVLp/EmJMSzAgw/BFRkHynFnWmWrnWk1Cyg6BVdbIrRTL35p6affjX/Ub0gxYYl
         JAaaGpXO/GvqrGZB7WUm9S+FC6Et1e823JJEf6CDczgmvIBlonNWzZ2u78Smbd9FxcJf
         dtGGrNFDjzzFPoHv5h0lH8XqJPeYvVH98C1vawg+hOElolELhjcVB339OUpBaLDooYVe
         laAQ==
X-Forwarded-Encrypted: i=1; AL+hErHlJIOglO2ClLDASDp7ZyGf4pj7fk9SOQqT6slRD9eKRSfXmFQVG51wQBpjneqoYpVzdedhtPvw1Y6arwye@vger.kernel.org
X-Gm-Message-State: AB4q+uH0qZT8PfAwIuG+BrAmYrKY9o+sVBpsZRVFZj3Twfm9+0LmI9yK
	9Oj4RAd8WpRmzwy8Uf9ZR0Bknhlx6mz+cPwSIPTUeMN1r2BoNzLS6nOIKSua21zpnRwmUUlxkia
	R3ZknGxaMVmaDh5ThAyd7RsfShg0fpuc481FwIUt3LBu+zoijdaLAfdfUmSK29DqZobulpGmPUs
	8r0og=
X-Gm-Gg: AZFdTZeCvLssulBSkwUUTKV8uDxqSbdcF532Oee3Ft5kEMfg1KrmL9YdIqOKrYtLjdR
	WDQzl8IJaQNcxrE5fKT5kKmnxq4ZMWnLS6pLwH85oiQW2bpzoA2KZmo698yRXMrTj0zNgJD57di
	ntu3TIPO/fqAxMCh8Blg8My1oPnQtNoUhNtoDv4MdC0yOvbSxWIk4dHj0yvvrbDUYX2GnbmP7nv
	jsq2yr4Z9EABbfVIdCULMlJzvTk7PQ2G2GtzLdA8cgFNN2NHaLfD/gLibOhX6UhtE9SExq7Z0Vx
	10WSj9mhGer2GMN2Tsimx9VuHF1JfZ8Z37xLgd33EdwOP3moMvVfNiAXeuWr/qmcckiouX1Yeq0
	XSMEwbeuQRCdl1bvVyXbp6Q65nlZrKHuw+HDLFO1EANmPbywWv4Uy6gO+m8QErzQvHreAmKhbbc
	s6L/+GIN844RLVQ7yzdm4zCrkzLZ8A+s7hefWi
X-Received: by 2002:a05:701a:cc53:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1b62529ec1cmr7230985c88.17.1797340671604;
        Tue, 15 Dec 2026 05:17:51 -0800 (PST)
X-Received: by 2002:a05:701a:cc53:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1b62529ec1cmr7230936c88.17.1797340670936;
        Tue, 15 Dec 2026 05:17:50 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm3821438c88.12.2026.12.15.05.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:17:50 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH 0/2] Add Embedded USB Debugger support for Glymur
Date: Tue, 15 Dec 2026 05:17:47 -0800
Message-Id: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPs9IWsC/yXMQQqDMBBA0avIrDtgQonFq5QuNE7sFKthJpGKe
 HfTdvkW/++gJEwKbbWD0MrKy1xgLhX4ZzePhDwUg62tM7a+4Tht7yxIeUDNMS6S0PngjQtdE5o
 rlDAKBf78pvfH35r7F/n0PcFxnPOzDSt2AAAA
X-Change-ID: 20261208-glymur-eud-support-6cfc16fa7f74
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340669; l=1538;
 i=gopikrishna.garmidi@oss.qualcomm.com; s=20260102;
 h=from:subject:message-id; bh=KGvi+2s8ddt45PT6NqOH+jlDPLUrW8eKEfBcfxMElkc=;
 b=xKk5/+8OGIaHgCAaB1ABWCor/jdJPcH0Ln6BrtkbTTLFyUm3L3WgI7DGbbwQefUYDR6KY+kea
 QV55KAtGOlFAkSILqqHAe6KflUiV7zaINN9Etg+Ccw04Q7hpmXHb4kJ
X-Developer-Key: i=gopikrishna.garmidi@oss.qualcomm.com; a=ed25519;
 pk=TkSjNEhrfsj90i3wkABTZtAjLNr2cfYsujaTvyOIDsE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfX4H1GNm5QKUsJ
 B37pCcTMqI5EZvyeIKRp7TvZ4ZVg6RVOVKnZ+b0Sv0+XqdR9AmWtyjaE6Xm+Pg3zk6E8lx6J2I6
 90d6Fkgv95MK1EYJLEhb6zXBeMNdHkk=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b213e00 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=MP1Md2bbZW14izTNhqoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: Go009CgWEbehvxOZGb_Ic74SUFOu6d5G
X-Proofpoint-GUID: Go009CgWEbehvxOZGb_Ic74SUFOu6d5G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfXxYtWyLFcO/Vi
 1y9QB8L7fMTruYFjLrGEf+aqeNpbD/j3io3Lm6KSOwdXHJ7Ctx3VzFBaZyXFhqeNbFWA0E7DpS+
 FukH8fOCR8uW4qTekiE5vLu9ZgUbMRmRQUqczcQuHAgaQ4j2zScnY6sQeqN/H3ZsRiX1Lm6qSyF
 JROrb2XRxsG2WWCtYWlYNIcQFzcLOn/0in8OxLH4WKJV0qjk+2xh2WFYaMJDTEHRzMVeKVHVdyy
 CJiVBEW5BSoJTaCTQnQ8uwgmBa6xhkMlwsFuRWezs+LGz2h7+NPJw2M3jp1+JZ/9GaqPEJQ6sWX
 3YtPb1IYPMV+C0oda5K12wNRhFSH+1tmJPdTmmYju7c8PLC/iSkAJ4AQT7PdWTk4iUrQso4j3BJ
 XpWoQcZwLAWhLSdlfiJ4Z4FU/aqO0SHBmSAVnLwl7kAEwSnhgiyJ+Up2u8LjtpTltfduNMdlcf7
 /d9LjfvsollltcZPUKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150052

Add Embedded USB Debugger support for Glymur.

The EUD sits on the primary high-speed UTMI path of USB0 and allows the
SoC to be debugged over the USB-C port.

The series adds the Glymur EUD compatible to the binding, describes the
EUD block in the Glymur SoC DTSI, and routes the USB0 Type-C connector
of the Glymur CRD and of the Glymur and Mahua laptop boards through the
EUD instead of directly to the DWC3 high-speed endpoint.

---
Gopikrishna Garmidi (2):
      dt-bindings: soc: qcom: eud: Add Glymur EUD compatible
      arm64: dts: qcom: glymur: Add EUD node and route USB connector through it

 .../devicetree/bindings/soc/qcom/qcom,eud.yaml     | 15 +++++++++
 .../boot/dts/qcom/glymur-asus-ascent-qn10.dts      | 10 +++---
 .../dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts  | 10 +++---
 .../dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts  | 10 +++---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           | 10 +++---
 .../boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts    | 10 +++---
 .../dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts   | 10 +++---
 .../boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts    | 10 +++---
 arch/arm64/boot/dts/qcom/glymur.dtsi               | 36 ++++++++++++++++++++++
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 10 +++---
 10 files changed, 91 insertions(+), 40 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261208-glymur-eud-support-6cfc16fa7f74

Best regards,
--  
Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>


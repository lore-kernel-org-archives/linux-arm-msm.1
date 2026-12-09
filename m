Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799844;
	b=aiXF8holGNyl3WpAetT4i6YVHj8Z0LLRQ25sUici+LE/Qg48eT+2qEvqUrMtIZUD+UiL
	 1BVrcXgS9o65TSpMLjArl73rUl0ab/dqROM9E8UeFu8if05Gi5iBdncrw56WlcwMN00G3
	 a0XDx181JiDpXrpKdVwsY9YJ4heDYcLn6HEKkigbikGtfdQoFO/F1MjuPSwJGGkM0DYAb
	 OkQFD5XxO9ivlgkOo7Ju6ZUjTMUVU/AR0IxTPLQzWq7yhYiJhZtlgjJNOlIeqWfTuosXT
	 gQQAPJ0VSvBuw0vSgQdWDeOugyC2uQS82bCTsYLNNcmFTp31lDtkT582ZRsN/PK+ltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XGh3/vOSLhu7bOGMJcv/A74YqdD7sTcDX1snt4L+7QI=;
	b=ikPxeUnOR+lujHyGuIg2EOG6QKCKqMNec7Wn9KvO/kjoLrqokZp4qJmv8iPGjLEjSnDb
	 i7vPsybkYOL3lZdYKzsVot9vHj0hJ+pomVXjHo48H59y5muEcGr/vYeyCX+9Vp4TmHgKY
	 5SPB0kbr8eyeS0RxSJQzwkraT4KbPI7CSfmYBjQaF0po0D3PJCgqRpdxenOHV4UbqN3rH
	 p5sMg0OmwqFv9qzn/+vLl1CRFG1GPHtEbE6nFNQRZCsWDRQKz+xWaSGhdDVy5MHaE8uHT
	 nGBSNDpPU7UMe7wQ+uiuCdOyRxRs/BGhgH9gDdVMj9ULQvbfqlNeY8tcX7BMcgs/WHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMxMI3BH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Otdygh54;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2323606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 07:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2323606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMxMI3BH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Otdygh54
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94Fg532796157
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 07:04:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=XGh3/vOSLhu7bOGMJcv/A7
	4YqdD7sTcDX1snt4L+7QI=; b=iMxMI3BHVEiB9Tvan7UwekV+oCfkWhIc2+/xw3
	RGt/VdtBGJCl1O+DO7pEkxxIH77cpLThVvwqHggFiRks5wd4RZyCIAkXn+H+SV7P
	tspUccQHLvTpwOSPsREDIJomDHAKCOwfnFmRK9AXo/aiThpoRvSh/tjuEguwYBSF
	+6JgTIkcZWW8MW4q3jgh0+Frr+qZ2ZOQHvqdWzmRQ8h20sDi0ZEMT3/pv9Pi/FnT
	1sB4ymZOI4OkE+tWj0b2oPib/ynvYvAJr4KmhQoGVUhLW6GWw9Q//y4sD4lxdjAv
	pmmEGqbk9h8GlrWrYjIcq3/ZXv4pcVatd2QPbGRqO8Rt2Mfw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2cnn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:04:02 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5b37993ecso1880313c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 23:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799842; x=1797404642; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XGh3/vOSLhu7bOGMJcv/A74YqdD7sTcDX1snt4L+7QI=;
        b=Otdygh54MY7vsLQJ++VFphJdxU1hIr8tiK3FPglgW+uZkDakS10X9p8aP6lpcjaa2X
         +rxxJIGdXw3EjhUeonH9rkvKefZWsK8fv1Ip+7AEHcZBXO9sEzLOxD2+3sGa74aJq/wz
         LDfNVQz1pZ32xrPPrBhun3nGLHE7N4Nlp0zKUP/pUuuMYyysVwZZZQkxKMjG5QrUiOdA
         LSdZ5OsOY42PL/uRtq1vjuRZY8nuMOGUHHJfyIg3jRFeA1hBJAxJDrarqZZXqn2hdZkv
         yWPS4YJ7B2DES3UP2sVtP50iVi6n9jnVmapAiPRw7K0U6S9Azf+TooPTX1SfNIZS8o7q
         aOoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799842; x=1797404642;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XGh3/vOSLhu7bOGMJcv/A74YqdD7sTcDX1snt4L+7QI=;
        b=Qpcegb1Uvsc8C95+yyRhg3wFW8GuiBUHunf1WXS7m2d+x6gWMTlCAJtl71IY0JQHVY
         7xYHAlRamy21XnyOvnMkBQPfzxwSyqB7B9G7mpAlkLNg0oyMWDnbjWRoSNkhRxTewMzX
         e95Ru61rhvXdKIK6n3kR+AeA3yOQxBbZUo+urZwl1l+g1Quj92JEE/dL8IZY6EDdmCuK
         2W7P7Mmsqhom+JvnRlG6IstcTFXcwIT+8gtoDxRzzZ444HbdgWlwvE8gf+HubpiGVjdv
         TbrmUiVh9b8zKAYTSQXZBLW7A3cdh5+KeWqzw3raf3mCIcfdMBJuA/lj43Z5/dDRw8LY
         1gIQ==
X-Forwarded-Encrypted: i=1; AL+hErEPvisgG9nZDfVyoHO2BNvjhPFzCeek0HhvENC58rUaRzz6Zd+odUHo6VqA3v7Hn4EI3hj0B54gjol5ym88@vger.kernel.org
X-Gm-Message-State: APuU4Z914RdQc6lIofFh0DRLZv4w+kyGd5NoSMmB2RTOW+ljY+jKR1uT
	ELQh/6MDlYHZ/Fi+qxWEExRDyVRgY1tJkxB1ymjMVB7ZUYphwfP3Oc/kHKnXBVgfb009BTifE+4
	fHTZbsOD4Q0tJBKKdHTfNMeEk/v7OuRVkrUQ42SFdRdaeVlsJyGgro52TXNufZyclZynK
X-Gm-Gg: AZFdTZcz3olm8vNei5hzM8FL2yK4xLqtsTMQdLzKoz1/SVcE7P6lDRPI6h3IknAvru7
	9Mc+Gjdh818UN1pECHHST73upjvV5/ucTU09MDd/tMQQ70etwg7GweZdp0w0QGOTGPQZaGVVCI3
	QrGGzL7I94ql7LsxvOEpf4tsAl118nPDbz6Cc0NGWZTn7uRzTPCus+Ck0na+mbrVpoZ6ZeRvBU9
	+mjE8NsXqRPr4ifUiVqg5MrUf+IWpfZ8Jj9Z3TIrzYkVg2Ko52H3B6uKe4JwuVF+y+hoMbNl+ah
	4H4cqgfInHYGVzps60irHDs6HmPxC/MuvSsrYog+XTguCnR9/yrMBDTjBkXTK1xR+8N5SgqBAqY
	tUw0+tIbkEmh/EHmjipwQmoOkUxQcrtosSfjPgEuUsyVEBMWX5eVfVscfHykUn/BcwNA29679GJ
	i1nlWes3oA6g==
X-Received: by 2002:a05:701b:21ce:b0:167:d73a:e994 with SMTP id a92af1059eb24-1b5fe8a7aaamr1358524c88.24.1796799842140;
        Tue, 08 Dec 2026 23:04:02 -0800 (PST)
X-Received: by 2002:a05:701b:21ce:b0:167:d73a:e994 with SMTP id a92af1059eb24-1b5fe8a7aaamr1358493c88.24.1796799841581;
        Tue, 08 Dec 2026 23:04:01 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm4812425c88.1.2026.12.08.23.03.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:04:01 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Subject: [PATCH v3 0/3] ufs-qcom: Add specified gear support for multi gear
 scaling
Date: Wed, 09 Dec 2026 12:33:42 +0530
Message-Id: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAE/9GGsC/4WOQQqDMBBFryJZdyRGkbar3qO4SOKoU9TUjJEW8
 e6Nlq67GXjw/3+zCkZPyOKarMLjQkxujJCfEmE7PbYIVEcWSqoyUzIDU0BoGCbrBhhCPxO0qD2
 w1T2NLeQS5VnVUqMpRRx5emzodQju1Zc5mAfaeV/dEx3x7Pz7+GBRe+4nU/9kiwIJqBosrLGYX
 eqbY06noPtYGNJ4RLVt2wdSXfD45QAAAA==
X-Change-ID: 20261201-b4-ufs-qcom-multi-gear-scaling-30e082d0aeb6
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Ziqi Chen <ziqi.chen@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: 4PwcX1A882YWAUC87irywlUmaWoW2P0W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX2/gBPvoaJxHC
 gbMAe73CMrnfz+qdf0X9U81Hx050gaOMCpW/rD+tcVSQUhxNa8JogTGN6BGFi7pLnavSiq06tRr
 EYoby+V8CCibzwSRPwF9zLC9JW3V8dxxnQBNxkhoe5iQte5csPLOFpS0top7eGZW97O9orJ7VPg
 ohvuUicF5GbGrFeFo8S+O+39+r/VnDx+8odLOxZEOKClxCcattOT6R8f9R01PTjZCjcPsyoxXFT
 86oQrBVqzbYdIeYq8nyBmkfEaCYYEatlzKpJ0H1sm/3mkmD+EPSipeBBdwcUYp9X6mnhX/p5wN0
 cVb+nT9KjgS9Otb0NPMVCQfdVG6+ZiNE9jIGZ7WcozUHVFKfMyGpPEIWHwwb8Sp97/0cb1Smv95
 ELDth+JQfiRN9VvuD73HSePNDlIJA6f61pEoNfqK/Cp0UuWElToKSkryL2fTxTasm3V1c5iDICC
 qeLv7B8SG9kq8b+H6YA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b18fd62 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ejdP1yvUa2r2zdMQHI4A:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 4PwcX1A882YWAUC87irywlUmaWoW2P0W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfXxwoZs6RJqkMu
 ACWNfvS9mRALnhkmlp6XTaV2PVhMVfMNbILk4L4z+uKVCqJaYdrFfpL1dI0m0M3D1c+rfiIuhIh
 J/6ZQPtW6feYglLVb5OhgPyEq5dpHw0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090024

This patch series adds support for configuring UFS gear speeds on a
per-OPP frequency basis for Qualcomm UFS host controllers, enabling
more flexible multi-gear scaling.

On certain Qualcomm platforms, the UFS clock frequency and gear speed
do not have a strict one-to-one mapping. To handle this, the first patch
introduces a device tree based configuration mechanism using the
"opp-level" property within the OPP table. This allows each supported
operating frequency to be explicitly associated with a specific HS gear
speed. When this property is absent, the driver gracefully falls back to
the existing default frequency-to-gear lookup table.

The second patch applies this configuration to the Hamoa platform,
assigning the appropriate HS gear levels (G1, G3, G5) to the
corresponding OPP frequency entries in the device tree.

The third patch applies this configuration to the Talos platform,
assigning the appropriate HS gear levels (G1, G1, G3) to the
corresponding OPP frequency entries in the device tree.

Changes in v3:
- Fix spurious variable declaration reshuffling in ufs_qcom_freq_to_gear_speed [Konrad]
- Fix s-o-b chain authorship: set commit author to Ziqi Chen [Bjorn]
- Link to v2: https://patch.msgid.link/20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com

Changes in V2:
- Retained Reviewed-by tag from Mani on hamoa.dtsi
- Drop __func__ from dev_err() [Mani]
- Fix variable declaration order to preserve Xmas order [Mani]
- Fix opp-level validation to check OPP_LEVEL_UNSET
  explicitly [sashiko-bot]
- Add Talos DT opp-level entries
- Link to v1: https://patch.msgid.link/20260829074355.946543-1-nitin.rawat@oss.qualcomm.com

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
Giri Prasad Goriparthi (2):
      arm64: dts: qcom: hamoa: Add opp-level for UFS gear speed
      arm64: dts: qcom: talos: Add opp-level for UFS gear speed

Ziqi Chen (1):
      scsi: ufs: ufs-qcom: Add specified gear support for multi gear scaling

 arch/arm64/boot/dts/qcom/hamoa.dtsi |  3 +++
 arch/arm64/boot/dts/qcom/talos.dtsi |  3 +++
 drivers/ufs/host/ufs-qcom.c         | 22 +++++++++++++++++++++-
 3 files changed, 27 insertions(+), 1 deletion(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261201-b4-ufs-qcom-multi-gear-scaling-30e082d0aeb6

Best regards,
--  
Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>


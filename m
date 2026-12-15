Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360316;
	b=0FHrEmA8X+LY9AmoxLQ+My8Qmloqp5DBZqwmUxqH+UdeGSj5Bx2m0v7zkO7ROuTViRNn
	 95cSrKKTRj8pToPaJNeKbp69vXIGtWKgafuC6m2hCCe7fDh+QJuZ2kZ4uRqhBKwlOpyxX
	 wNoqoe7HuurIZ36/lISE+xZZTqVDhY/8QLwHVUduQ8B5mXzpnSnQv6d0piKrt7tp2LlDN
	 bVc8Rm8hb/D9E4cCfoF8rG0Ui5revP0CaR0l4x9KDd/q95aw4TiLjDwVMOsdAhEWbeOrq
	 ZeN/HqID66T2FJ3cqwj8bNiimdk1gmSDvB/cge2lem62dQptqzovSzVWKQicjan04lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1sb2fLTSpZFc/vCcMfGvp1ECX0os+QGC7K8o76K+duI=;
	b=OTrPYDRqshFFg8jq3DxGXyUcX5g069a6CQDO26lKCbQ7aUcF+FA+dHQ9ZDwm9Q1I/edS
	 Hov/NspVp1hIP1svzxy5j0j99KXlx1Hf6uyL9DH7FIEg2ukRRbpzQR/YS2DX58K08iqHT
	 s8XHyxSK689+ja4EMavjswBxy83ErW6oPkzpY381lXXROXnAoita9Ysz+mX0PbsTmCag0
	 KFK4dbIwdfObavXflBHq+nGYN9uTgE+1IVBlLB2F9wE4RB8hJVJHe3o6f2vj69LzohPqg
	 ginekiKa9T/L6musjM698vIigKrAANOOD4ipI6qPwEu7gIkxDB6xOHthx21BW847Wpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vo7AWPKb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XzYaLYF0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3C8606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E3C8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vo7AWPKb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XzYaLYF0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwZMi4032109
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1sb2fLTSpZFc/vCcMfGvp1
	ECX0os+QGC7K8o76K+duI=; b=Vo7AWPKbysbnB1cPLc+y3PgIHS8JkPtAziwScp
	qvrJcoTsyXAEGGF85bSveTAJYT7prwzc7o/5BUk6QRfvhe75CLI+BG06b9i4ZDcI
	KQGo2pU9wpyR+j8YYnjIkqgROZFzj8tGn4Sy2Y8hDCGZz/9fxbiQaVEqLUiqgvSa
	+AbTO1mVkWMc4vknY9SPUPWm72jA8v/nbPrqa4QogGYPJA4IJ1h4X9C18On/qyIs
	6g/h4j7F6RoGD6imgLVWq/ZwKxA+ktwqgEX/ZlcwSwke16wET8UaOV/nNXixR61a
	YKB+LmJfE3ADabccdC0iJqIIdm22MHpdhLLjqXk93r416nYg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabyqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:15 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a12a8e371bso243014241.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360315; x=1797965115; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1sb2fLTSpZFc/vCcMfGvp1ECX0os+QGC7K8o76K+duI=;
        b=XzYaLYF0TNa7li7TbMBPZsWRd19A7eqkorzC7zEbhogIBa3flNEZoAR9n9LttSswkM
         hWtQmKVz2Zez0JpHbsZTHwiU1W2hYMantyJADtOPk3uTRytUr6bpJyCvXwwziFAbU789
         oLoAsF58Re7TsaiqgbfSSlZB4AfjMn8/aUSnMH0h08b2sZecQs4piQJuxw/ggTofUzVM
         XmnuVFUMef2zm94KDSoTJg7QLhxao4op2ds1FXnWix4LdNbDq+MzAp3KNpO/C4LZ4dJk
         0iaeoAqT1TOht5PyWBBXp+8EMyzDHC4xry1f4qX3vj2j0pAs+1xcyC5XIEh2twVL14ZA
         JR9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360315; x=1797965115;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1sb2fLTSpZFc/vCcMfGvp1ECX0os+QGC7K8o76K+duI=;
        b=CG/WbL40DC3SnjyhGKWaHig2abqEFK/6dI8jaZMtomKPNaFZujTBpiSPxtE31ZPaqs
         XRSpbkzZtoWPQ77aFZTstJP/Gw0DFXgC24yLScVnPY+oPWV1Lpd3Q0zVE87BCQJRo9vu
         DwBOCnGh02IdVmzccgeUotZ09HcbEY8K6oOoNMdszBIuLbREEolGj1i4HSRNnHxEPlo/
         wtW/3BIqkTeV7X1Q5QBPKKW1iLfVoo2vqQsSbqpQMoMcVQhIrrbtCYFW9k7ndTzpn9W2
         ns/Z3fdvAEsYix3mE2M6WIfQMvw+vDEUddmsYRDjn4rFhjl+Vqn4fpyPQGlNRjBbMOf2
         HXIA==
X-Forwarded-Encrypted: i=1; AL+hErEJJ2YmbU3F7nwPeRfwEVCMu7G1onEdCZjTCZpnmyEVprE6IEYB7QskdBYwnoqh6+y1rtjzSVKPDtXDBNcQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEz1D3M5HkBxeq1D99zrVW1vU/IKGWrhw0Aua2GQJUgdGxzbWE1
	YG/mvdk9waaDxX6emF9s2cdfuvpWowD8t4v+Dy9tWxuV4NlpQ7ndR1Hzc9WQ8LfbOMGyzL7MenR
	+J0PXDhTaj6pjthVEzqQ+nBcXpXuC4lI/SMxgw2WWEOPLEvgBNbzsE7mtVMEwIjpHAJDn
X-Gm-Gg: AZFdTZf/bymIptB02LUm+7RHfD3olBhU2MswSngsiNcgNIC+jBzg7cWRGhgHAk8d08o
	TzC7eJvRkFxopzufLvOc8l1jlOv1B1VUV2lmrEbFkdlaGVFRo212VavVUUwUxZ0uf7PJ+O5EfuW
	OPIjn4UvVNK5FL3vhRW3RSXgxqlqNrrq1Pun/P/5b6YUFc/DLtCDbNJtMqa79pKqCmFGJhGzs9U
	GLtAgsoV0WJ3VABK9gVnz4evVLfNfKAep/tvWepoJiGVj6xVlkPlb0z/BWSGopiOrMQbJ1jhr1L
	rZSb/ThO2ETasxTCUlDnHxwRik/kvwYtyLKzy+tT6shJ/c8x2IEWCdwdRt9cqMxggYPbeCU18l/
	KHO5/fXFBzHHeA1FHC0DV+Xkpv3wsYDkDI03ZDIEXzjSdgv2I8d/t3AOETZ8PGVLgn/erp7V4Q9
	elBaJADwItIIp5/E1ol+9bIM4Q9Egq2fjj7Pj/sbzGoMDnMe51eHEE5GiSDZxOPPGVBgqmjKAv
X-Received: by 2002:a05:6102:4188:b0:7c3:9b8d:5124 with SMTP id ada2fe7eead31-7dbd0396036mr285347137.18.1797360314457;
        Tue, 15 Dec 2026 10:45:14 -0800 (PST)
X-Received: by 2002:a05:6102:4188:b0:7c3:9b8d:5124 with SMTP id ada2fe7eead31-7dbd0396036mr285334137.18.1797360313977;
        Tue, 15 Dec 2026 10:45:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm654761e87.75.2026.12.15.10.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:45:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/4] usb: chipidea: prepare for the MSM8974 HSIC host
Date: Tue, 15 Dec 2026 20:45:03 +0200
Message-Id: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK+KIWsC/yXMywqDMBBA0V+RWTuQxEeNv1K6iHE0U/BBphVB/
 HfTujyLew8QikwCbXZApI2FlznB5Bn44OaRkPtkMMrU2ugKJ5ka+ygxCHv0gVfuyaF1uqiUs4q
 KElK7Rhp4/3+fr9vy7d7kP78ZnOcFd2K7onkAAAA=
X-Change-ID: 20261215-msm8974-hsic-chipidea-9a1350a90e34
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2146;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IkTIfkHtNyqd1i7w4PzkvvUzKjPB7SSyp8UbGCVmGaY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYqw1sIhmPDugP8DmiWfoswZj5d5yjHze4KrQ
 RCxM87WtXyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGKsAAKCRCLPIo+Aiko
 1X0tB/4nTtZ687SxQEKih3kl7MURpeMKJPwviDDK1uyvJ3/P7AIyHkWhkaL/OssP1U2RYSgnF9Q
 iXW8tTpfEjvUIbS1bdunzmMVm3GEsSmVVt5uHTZX4YNpO/ci5r2Cixxnr2VKqFmBPJSYEE0iJge
 iFzXaGyKeHUJL/6XVyipcardX3elGxRggRI7A4vC8EaTw5P6d82nF5w+j/LhrSSZzIEsO6/jFPf
 4Yhel60Rj+/8C1bQsQvC3UIQ9glUJGQ4gI9sPjkVCVYuo04bjUFOn2KnaCjRrMegNqgAYRzJZqd
 cSH4ZmSudoYF0Ands0R+edzt6eXFfP3tpbYzjs78kzL6T/d/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXx83IczFFwRnV
 Ft2wV2KmnvvqJouE+6wt48UAF8O86PNC4oyFSmPPbX/LJiUb8y73IIKPEvsNJ2KAFBdIOoz5Oct
 Khpb/3fgNfX52E7DHRYEcmUYoAxKlEU=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b218abb cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=Omj28KKpZ-FVR-s5TiMA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: i1laJOab5utUodzoJNMuDRH68persdQR
X-Proofpoint-GUID: i1laJOab5utUodzoJNMuDRH68persdQR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX5mhhyN9u56gL
 g3qpwtk5jqisueyuratImTvWlTc78nWUsoq0gyyZyZo1BqlG9ZoMB+JwPrcWDyTKwLcAF6dbM8l
 FjNwPjccXvnZu0scDmRJDOYx24TivDuo0jmtn0W6/LXniFhh5tV8iZ7yUOtX62s9UHBw/lCotGu
 X7NCxPrBsw7irF4/Daob24pRdLcGnvSEKmuhv9nfYb2jqG0tLfLFIeo1pIfpXpUAzAFVBrpxvUc
 kK1ZuCp9FpKyfNGQ6TmeyFkoFQLh+E2xU5ZsXcRvjVocdlBCyCaZBCl/xen5ZQa112b4l4Np4Xg
 Hp8/Q5vKmErR7Z2EoJbopHG63SeYkof4WtFPpQVn7cDGeT0MnfzXHMOc62Q6X0WelPXfFd1S42f
 TyLut47pdoKp8BXJAK5GRhAVigdEIssZthBn5QM6O1rgsOoZKh5msjcopa7FIj2X/AA7K8WuLeP
 gza/qzZaZHY31vfP1ag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

The HSIC host on MSM8974 is a ChipIdea controller with a dedicated HSIC
PHY on the ULPI bus. Bringing it up needs a few changes on the ChipIdea
side: the binding has to allow the HSIC PHY as the ULPI child and the
VDDCX corner vote, the MSM glue must not let its power domain be turned
off underneath the running controller, and the PHY needs a hook after
the host has been started, as the HSIC PHY latches the device connect
at the moment HSIC mode is engaged.

The patches were posted as a part of the MSM8974 HSIC series. Split
them out, as they go through the USB tree.

Runtime PM support for the MSM glue (CI_HDRC_SUPPORTS_RUNTIME_PM) is
left out on purpose. It requires low power handling for the PHYs, the
HSIC wakeup interrupt and restoring the controller after its power
domain is turned off, so it will be implemented separately, for both
the OTG and the HSIC instances.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Split out of the MSM8974 HSIC series (Krzysztof)
- Dropped the asynchronous wakeup interrupt and TX FIFO patches (Peter, Konrad)
- Fixed runtime PM terminology in the glue patch, dropped Fixes (Mani)
- Dropped the NULL check before phy_calibrate() (Konrad, Mani)
- Added the required-opps binding patch
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com

---
Dmitry Baryshkov (4):
      dt-bindings: usb: ci-hdrc-usb2: allow the HSIC PHY as the ULPI child
      dt-bindings: usb: ci-hdrc-usb2: allow required-opps on qcom controllers
      usb: chipidea: msm: keep the glue device from runtime-suspending
      usb: chipidea: host: calibrate the PHY after starting the host

 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 6 +++++-
 drivers/usb/chipidea/ci_hdrc_msm.c                      | 2 ++
 drivers/usb/chipidea/host.c                             | 3 +++
 3 files changed, 10 insertions(+), 1 deletion(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261215-msm8974-hsic-chipidea-9a1350a90e34

Best regards,
--  
With best wishes
Dmitry


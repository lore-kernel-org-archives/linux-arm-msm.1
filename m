Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536741;
	b=WHkR1U5fBs970JlvlRRPKqiCzGybpLuv7N/iuQa6Jqpf7ABOiEXj23ce2F2KUhJGD8pW
	 sXsYnlQcx6BHz3+oKtdT1iH2ED+sbbQ3O7xbS1zQZgMy5pU1l9DQjcZYsUFGvi7AVrnUD
	 0zGfXv42/K8DC+I9RpDlekhlXXaPS9/bgH7AHkWH9cS9pVjmwuzGUriBzi7DGdfb+Dtue
	 MZmU1WezMo066oVUus07WFFUPjyevHfQkQakKLhxp13YEJPwCcndbksdba+re1F6xEgck
	 G3RwepX5IHlhYQ9b1SveOv+CaNPjBF8bUCCZ3tLbjHiLGrubhUF8Ui1o5fy5Eo+VtlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536741;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dGu1Pu2GB9hiN0dATRVVf82cIyKbVTHKkxea5pdfBiQ=;
	b=3PsSLiepK7JGBn3Wbg/7G+zw10IjoAPwDkitmUH7MM/0C8GHFBZBvyALUzJFUpRCUck1
	 K3COLHLsvaqhSgkk+jSGTJXdj7duFqLW0u0flL1hb8fQ0SBnxZCDavi42xOpDWo0o9q+3
	 RJ2m8sLn7L1j7W7K/pojkg2aKXGREviNZblNBfZrTV4CXqQEu4uqEawDd3sduo8z0dHJE
	 twz0hBx6Z028X41BPzQT0yqhaXv2jp+T7W0grhT9XlsI9H/pKHmFMsY2aRH43pPWnq/VY
	 qcspEPRdPRnpaQku8QwHQuIjRHgf6xQfrduUNH70zTgpCMnA1C1WSJ56Oxkfm6yq39A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EOsjavgL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9uLDOOD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57FE606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EOsjavgL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9uLDOOD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJb0IS225092
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:45:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=dGu1Pu2GB9hiN0dATRVVf8
	2cIyKbVTHKkxea5pdfBiQ=; b=EOsjavgLJOhdY96ZHUjgz8AhNu7y0mrOHo/mCl
	sGuJ+atBtUGOrvLEvuRJ/MrMtSgnf4U0jc3ofpR1IupfrCvhPfB0Q2dh1L4ocvKO
	T1thBm4va5Te+ZrB69/zpw+tY4fZ1aXuy/59kwPAh6kI8xrZqtjNEyRZ9BeMxM/K
	CnroYiJtTkH/npkiHlbVSerWLn6eipWX8jrczqnR40leepxsrsO/6J9KbJyM/1sz
	K1kJu/ve2JKj8iVBxTfTviUozn1RDP4pOz6KBz+VOtmI1UQDoH7lgcr6zH2HYws4
	M4xRgM84h4icf/eKlpU4X+zqqwnoPj0UMP3zc8tBah0FhLPQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq69b0n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:45:39 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so241450785a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536738; x=1798141538; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dGu1Pu2GB9hiN0dATRVVf82cIyKbVTHKkxea5pdfBiQ=;
        b=h9uLDOODNYXQdbM+iwEgeH52vIxbSUPePfn8oQzYBE+EdWUCoGMxNSTAyDwU3melqf
         3V7NR9e8RG5oqN8jBaxd62lv8u4PsRcfAdrh0B1SWr9lBEBQSr1+uSysW8KUZbKWCJOo
         PvdQgs7pSfYOYX4wrWEZDg7cqR/a34TFv46MdpdH1iTpxQikkKITZX1pw4gi3xOIqzWi
         /IoitLhfxrDipRiQbhX0/64l4dDY84xMJBNa7yWc4HTQBPaLUn/MS2/8C++r5dvSHELw
         0fpjZ66B+EZsOr0ASMuL87VCxW63rRjnYPdWpqS9NAKqW/WStaqkWH9yIbd6NqmYTT9D
         qWnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536738; x=1798141538;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dGu1Pu2GB9hiN0dATRVVf82cIyKbVTHKkxea5pdfBiQ=;
        b=Q18LH1p2RuYP4iju+WHT2QbnfDMoIxXchi9+9ZtYccwGj6ZofbjnLeB4aIjxyC2YgV
         NMgWWNV3dSM/4f2cXNb3utTFWNL5mUAMmjTH/1N/Eyh7Tx0VN++l4OL2QRsG7uy+aCMR
         9u7R9SxxZMOGPz5fJ2rwSfCvoHyeLKZFZe8P1n3JY0XN1e2aAGN1h+4vSJmH62uAf7vc
         e6jzqWmoRY3zPPaxYvn+tduzlR6HsmVwp0IcDilhpi4K2mKMplITIotHbDbcZoJshQdA
         hhetBKoYXe1Qjfiw7c3AAubcFia3f3zRksGDWVpb3sLFyEqImrR0zZGs/DOOytvePEoD
         1Tzg==
X-Forwarded-Encrypted: i=1; AL+hErHVu63N6cDU1Ci4U7z08Paea+odDsTKS8s9w94vsldWK/PXwDpcskTysKQNr+DZqcEI9HACibjqltpvZQjL@vger.kernel.org
X-Gm-Message-State: AB4q+uHCBnUL2HK/kuHrqy6Yy4Rf4uRHh/1GnXYYiKRPqvYbHq5GN2so
	h8kJ0bWa4shlG1w6k7uvIIRkM7GDmoRtB5YiH0bIJ9KYykTuDI97RNHAIxlVmbHX9e2eHnCxb9G
	aHZUjMJ1Qmt4TiMrkpDjNgH8VJ7AhWV5eaKg+e/u0Rzp7BHazkb7Y3cTQGQdmzv9+pTWD
X-Gm-Gg: AZFdTZciw8iAjovD5eM3hG+55IsPjPDFEDLWrglFO3aaKndd3yhkIJleEpRzpx1RpTs
	1kQEg7PHEv0xNKZ82swrBmDcMJb2zmG95oLvgPqa6M+Qel5Jk0YALpK6WMslaI/J4T/cznxnRz5
	7adfQEamlHoXNT59c/jJsNmu6iJwxVg7+MJMnVtnttU9f+UcvjRdxOcS6LzsKNeNWQzxzWUBbzy
	IJUGgx/MJ7ysgYAqAKnPJF+AGUGITONHSnx9rEOxxIXf1AHQTCEgFRjR4mmnEETuieVMy3wmYxK
	8G/yxjAdlRpcdLJaZtqiqRTW4OJw3K1q6uwGyzHPfswW2Yh+8RUY8R5czXiVFzfA73ZBuO2BjMA
	m6r+hL4n5zCXPrGT85crUDM5AfrvdoVWrnsVEqY7C46XH7sJMD79MJdARiNeWCUGgDiu/X1NPIy
	izEbjkqM4nAuvjUX54HG7QXXfz1UoMX65kss5uqsIN+j63rbXun6ZF30DhyCvCxYGlsT4O2Tkp
X-Received: by 2002:a05:620a:a18b:10b0:949:c60b:7b5a with SMTP id af79cd13be357-94f12e8f7f0mr387802985a.52.1797536738341;
        Thu, 17 Dec 2026 11:45:38 -0800 (PST)
X-Received: by 2002:a05:620a:a18b:10b0:949:c60b:7b5a with SMTP id af79cd13be357-94f12e8f7f0mr387798585a.52.1797536737727;
        Thu, 17 Dec 2026 11:45:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/5] Fix the SLPI fastrpc sessions on SDM845 and SM8150
Date: Thu, 17 Dec 2026 21:45:28 +0200
Message-Id: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIANg7JGsC/22NwQ6CMBBEf4Xs2ZK2QiWe/A/DoYVF1gDFLhAN4
 d8tePUyyUtm3qzAGAgZrskKARdi8kMEfUqgau3wQEF1ZNBSG6WVFFz3RZYL7kYSymZGN7m7NKg
 hLsaADb0P2738Mc/uidW0K/ZGSzz58DnuFrX3/psXJaRwRhrprDPnwt48c/qabVf5vk9jQLlt2
 xeWNYJDvwAAAA==
X-Change-ID: 20261210-sdm845-slpi-1a462f5b7fe2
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2908;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4wRWbNOnOLkHbPsn/C0wQmuh1LmTGs6T+4UHG5VUBzU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvatu7JdpW+89wHI4CMml8fWzd5vM3MLpNOI
 2f130AAkVaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ72gAKCRCLPIo+Aiko
 1aDdB/9JkC2tFCwHoL3LXMR352+auphZqJFDtYAF+TFgJxHtEijj3qNb+h2dW4HaCj0vhP+97GN
 tjiKgvKhG+cC3NL8K5E99yMbodZFHReauzEkI9WSeAabZ0MvdOYPKzumre5DkTd/VOSUi3V0Rbt
 lgR28FEIYW9/wwjYTcvTlJXmhzoehuIBTjcWdhwB3zmROunduQHsZiRe0uo3XENqMF/j+f3OYKH
 lgKL2mWSJKELhFM+nql6VEdiUzeLLEafF01ti1OfSm5J0Lc/OGC77KILqpdGCucK44dY7iaE46w
 l550AFeq5Br22JrAEmN0jJb81m9BtRQb32mbLx0/KciRB2fl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX2U9hij14Uj0v
 rjhuiRs08WNB74rJMeY83tgQPaaSuF5YT6mdEJaZKtPT3R6GcPYpgiE4OPJ87sTAzvNLOtzkUsL
 GJ0gzs9+nSv40nzBh8XNo82rDXmwDfwGr7S4TBXeNd3JURjMxuQUg+C/1vvgvWlZdHjosVp7ByH
 FvwJRSN003xPDcK+t49phyt00Uqmy43CueieofbIgckVgsSzEKvn4ckEBL9JFCYoShHAMw/Y/h3
 WBJL5t1LuaC3FLntLxSS1g2OyrC9fSzx6IsWM0MLlMqfo90Fq/KEuPQSOL2FS6lGxJYBERQM98Q
 PTK97eTYbSxBFBG27ouLNRCw+5zgfSt2RbN5+H7ThD1a4tsSnIIAzN/Fj3/V7qAM/x0QCUIB8DL
 LPvgO421CQp8baFu15AcvKUvhwx4bYACPE/cr7m9Z/wXFqkmv4nllzXy3YE3FI8nV5oyZMP0q4z
 Omu0wzdik/fAwQKsP4w==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b243be3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VTuYLJWuAafs2SjSZdsA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX7RAW42JSh1KZ
 HOgQWpxvVPkGCaRbEbAuIUgJ/HzgDWFGwbdGMjDXfEpffvG8t1S1V7Dz+SawpozklDAyBvkWB61
 g7JGx9vwBNIeIcRKAbCSy6ydVn1R5ds=
X-Proofpoint-ORIG-GUID: KMBtLw4-kcfGdAmJd0xBXgL5A4Pl_Xq6
X-Proofpoint-GUID: KMBtLw4-kcfGdAmJd0xBXgL5A4Pl_Xq6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

On SDM845 the SLPI fastrpc node describes a single session with ID 0
and no iommus, so the SLPI reaches memory on its default stream 0x7a0.
That stream belongs to the hypervisor and only maps memory assigned to
SSC_Q6. Any buffer outside the fastrpc reserved pool is a fatal SMMU
fault, and the SoC resets as soon as the sensors stack passes it an
ordinary buffer (e.g. on RB3).

The SLPI does have per-session streams 0x7a1-0x7a3, selected by the
session ID in address bits 32-33, like on later SoCs. Unlike the other
DSPs it does not strip those bits, so the SMMU sees them as part of the
IOVA. SM8150 has the same problem. Its compute banks are already in
the upstream DT, so every translated SLPI session faults there. Patch 1
makes the SMMU driver offset the mappings of those streams, patch 2
describes the SDM845 compute banks.

SC8180X is derived from SM8150 and uses the same SLPI streams. Patches
3-5 add the SC8180X SLPI in order to be able to validate whether SC8180X
follows the SM8150 issue or not. It doesn't: on Primus the SLPI works
without the offset and faults with it, so SC8180X is left out of
patch 1.

The DT patch depends on the SMMU patch: with the new DT and an
unpatched SMMU driver, every translated SLPI session faults. Please
don't merge patch 2 before patch 1 has landed.

---
Changes in v2:
- Rebased on next-20261217.
- Replaced the fastrpc IOVA window quirk with an IOVA offset in the
  SMMU driver, which also fixes SM8150 (Sashiko).
- Dropped the fastrpc reserved pool and VMIDs from the SDM845 SLPI
  node (Sashiko).
- Dropped Konrad's R-b from the SDM845 DT patch, it changed.
- Added the SC8180X SLPI to check it for the SM8150 issue.
- Link to v1: https://patch.msgid.link/20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com

---
Dmitry Baryshkov (5):
      iommu/arm-smmu-qcom: Offset the SLPI IOVAs on SDM845 and SM8150
      arm64: dts: qcom: sdm845: Describe the SLPI fastrpc compute banks
      dt-bindings: remoteproc: qcom,sm8150-pas: Add SM8150 fallback for SC8180X SLPI
      arm64: dts: qcom: sc8180x: Add the SLPI
      arm64: dts: qcom: sc8180x-primus: Enable the SLPI

 .../bindings/remoteproc/qcom,sm8150-pas.yaml       |  5 +-
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts        | 12 ++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              | 64 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sdm845.dtsi               | 28 +++++-----
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c         | 28 +++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h         |  2 +
 drivers/iommu/arm/arm-smmu/arm-smmu.c              | 21 ++++---
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |  1 +
 8 files changed, 139 insertions(+), 22 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261210-sdm845-slpi-1a462f5b7fe2

Best regards,
--  
With best wishes
Dmitry


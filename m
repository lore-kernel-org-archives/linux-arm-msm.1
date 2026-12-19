Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646635;
	b=LfCSdMHsd0Ptro8sAWAGEMhWr56wXdJCgqz91O2b/Lus2Ir3Afi6CtGYjtF+sK4Lyx+C
	 tANW/hkXIsJlMkWzaFlvIo6C9M0txQrl7z37GubxRWHmKmcxim7G+MJTTk+2zVk2fb/5K
	 ahbx7DkD6zv8fMN0w8ppIMs8KxN0K0Swxl9TwgrebouyMXR6kv1v2FWjMAn0bXbTnMhAE
	 nl3GIhT0qGvtL+34wZqLN/mBFS48jRejxkR4mbw9I2hdN3j+hMVQoyMxuDUht/QjxeNfv
	 yKfYQxEklzquiu/z1j/T0UGPuehw6Ft16XhVg1L6o4MyfaXA2AMwYrz+xYb36OKUKXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
	b=CS4aLABtZNHqkHGuvCf4bbm9L271j6HA5nmSWi9VpxC/m9sLoaIJrcJpVYWoFRq6zFlW
	 dqXBSycAcu1P13xanBa0ppqSxGCxGdpgXyIabtJCXSrWoPOpG7WdmhwOtfnoP3YbAe3lb
	 qo2Zh06jAJ/wAkmBO+jXlq7nYSogSymxLODvaLF12Hj0SYMd6lSesNWBQ9SWqFwI0JnQS
	 g4BtgbC+ik49ScqZgv0gxKKsOqLMirYXYTD5LCid4vdYfDEf+3WHaVCXFvBW7uJQDcoI+
	 n99XvVtOgvA5ViEMWl+xX8momd0RuFEeKXwu1uGFRcMowy6GsMY+BqO+aUrPN7vguSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bqu1+D5K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zi+CNPd+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82013606A334
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82013606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bqu1+D5K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zi+CNPd+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0Je0n1309025
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:17:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=; b=Bqu1+D5KJTAw5cnd
	HI6wp8JAL1CXjNROX0l8IHSTSApwTyKooCzh3PJGXpaaqYkpLxFWNo35Nwmj27uT
	oIhp/AAwY8hm80f4k6qDPl962KPz4MMKs4n32zGVTGaP3yk5Ga7yE/HL/aDMwR8C
	dhbOVFckbe4njyX+q7AmEBKBnBM1qOO/m63w+eELwKkE4zYXq7EzBV/yP1JyGDs/
	Ydi6DB+jgAgWenQFk9GEQEme/40LsW0MWkgtlbAX6R/qgtANocSoIzqipMii3Xb/
	cM9a3IrcpB/IwDu89bGozrqZG62IaJdpqwo4ZX+J39++KX45QksJzPdtF0Q7n4pV
	ivJaZg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nr7y9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:17:13 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso1272635b3a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 18:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646633; x=1798251433; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=Zi+CNPd+F1TpbbdxrOk1YjfLbcaovYoKzqbxCKBfo5xl11QGu9wagwMBzOFoOUGm4m
         hsHyCeBHiRwuZR7vyAODS2qpTjlSj6nnbB48aDIG1PIYpcTu1qKxv2b+WouUTPBM7vfi
         yD6OBswloHZYJr/lK1yg8WHfotITnC26SlF43xf7re4XUbjXVjAxEdlhk5mtiSjXg6P0
         y46wJGlqVL0rh6gPwPHLb8tJRNPtDF6F61VRbaz+BpHWWFONOR9gQqXEugkEmwjAh1cZ
         +HyI9zjgXrsvImxqthFoF5T9uYrk4TqupBXQPETVz7qvTMW0ljyDZOJe2votQDTdUF1d
         Tixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646633; x=1798251433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=WKY3PKCT+HdyNYm3JuO4lVWoVBFBpK0aQWeO4VZdVrEUMq6l/BCAmpMJot4ppMDLQK
         VnAs7gO4ZT412j0KD8bEfYqqUnRSfBMPHxnzR6LZSCHfV7B8uadmHBr5R0uVQxTvXAah
         OVbiLzTWZyLYN/BaLiWyr2EQfI7Pz26XWFmmy1vxQbhhsoJLHBJHRHEGZlGDapElTbOJ
         ZZY0nvqSW1KBbfhCA1bIkS+lcGHpfL6cUsWIexXWz6Up64PpRT6OYjwdcf0isLlnDrvn
         fGtYUxY2o3mKhrYkIuhIVD4qdN+gOxZy0qum3pblhrWuld6RC7bMRwZEVn4OVBYTdmrx
         7tTA==
X-Forwarded-Encrypted: i=1; AL+hErGHbWAyXYtr+A3aU4ytsdzJtltdDamJYYSWaV2XLwf05n/s2uexiyn5Rjc681guEqXm6Sj/nLks8Wfy/H0K@vger.kernel.org
X-Gm-Message-State: AB4q+uFSl5RJC3g+ZYHeDXQ4/KSgHmSsb6HNWdJkFaTR5ksGzuW5/Po1
	SGv9Y2upFTEATqW+ZX6gpNb7xBAlbpBTkgxHqqCvqYf+8Euh8+L25wnSreX6el2aKKF6gJj0PQN
	hVEFuceJ6d8z1RY2vR2Y1Efg2tDopwYX/VVXhYwCw4u4H1fxV4l06Vy4A5iovRkheUDan
X-Gm-Gg: AZFdTZczYe9mLGkQYN7kp0dDHTr6gIMjXhfGGy8VnKVGBZQIUhSNMxQtOGGHkhUFTN5
	l8ij4pg3+P3OgfBhHO8+MMuYgYHd5mcY/3YsMc5G3Abaiwt0ZlJ4HDQej+TPhWIAba4CJybOZC2
	xh8FexIb/uY9ixKKaPxt8Pft6AF7BudoQcH6JChTqHoHQzfd79ZhfOmYyqPI6I0cMKRi2HdNYqs
	grcaFXp2jMQ148w4yW4ias7PM7N3KOIr9IaYRAUulZrYZRwD5zBZ6fRkw/qu/rR8cL96DGAbDxf
	SfyCninEKDRdDO1aGz+TxiY+483vYir/uhGCZ1HzjYUNGqHnNg3y31AnU6flSCGaPte2gc2uQ6N
	RpqBln/1WIllZ5/icAXLMmcGZmy4t4Jmc5jXxUliCEwrJB8N+lfc8efudC8mXvjFy5JIK2r19gu
	agwaM7Py4UetGiCj4rpe4=
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2677205ad.41.1797646632608;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2676975ad.41.1797646632151;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:17:11 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:04 +0530
Subject: [PATCH v7 8/8] PCI: qcom: Enable ASPM disabling during link
 retraining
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
Message-Id: <20261219-bwscale-v7-8-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=1054;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=i67JJonpgwfnxwDe7I+MDq9tUPpBUXXs5wrlDi9wsFQ=;
 b=YKAim5Zxr8AbRjqm5P54zO9n4+KcugyhTVS7FyNkinMqNzBDoaiGGAGLCwVNZfW4XMZ6yMLJ0
 475RZ+LzOwdCiq6qBc1eyglcZqZbIzGUDZLByFeg+5mUputFzoogS6c
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b25e929 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=HRYS-n0XVFqaSR6kwB0A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: Ds4zw3rxnonUQ3ExPa34f5uaTKMqabR8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX8vVY7lZyx6tO
 zYelNijejsCfafJMKCZrApiYuWmQazimOTDRv/+2B/x2FGCdyhx4nLiPaWO8bSSi+F1eYIbJGAE
 rYji6gV+0zwROPv8Rj97ZeNUUZRzzRyRr6um6xiPxaUscYJHS3VnpD2vvK12DvqPvNSZP3A0SjM
 GWcp3MzfgAkuvCjMYnrVZfgGyqe9d5MOhkYlDMDuLF8E2SJESIE5hJZOqJv1Ylv5g18LzqL2qdO
 JtloZ0g/RMVMNoy6sgIY+Jc40jKozCFnCq4KP2F0PhYmjsJ1T7mrLVcq+UMbrJ0tJT45YTZS+jk
 Td2q5LCFamAccMHWp6PeW9BYV5fD3UWmOp2x3IdkloRxGnAOfPfypmE55EhPeXoR4XLa98DJE93
 lND8fVNZT+6n+QHsXSDKTaU0Zei0UG81ZtDb/O3N5Pj7UQ4fezulC3hj+aPcLvn/U00kJRSiPv+
 YuFYsqBqK1fm88Ym1EA==
X-Proofpoint-ORIG-GUID: Ds4zw3rxnonUQ3ExPa34f5uaTKMqabR8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX21NBnBNLr6oi
 8Q6yU3/YXgQB/C7YE8hE2B0KPqE/PA8wiBaNBKWk2mGXGndEVTxeRRnxNEupfg07EFWv8mLFAxQ
 i51qW2472be8Vj0kPw9ujI1g7kYGDWQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

Some Qualcomm PCIe controllers have an erratum that requires ASPM to be
disabled while the link is being retrained, otherwise the link state
transitions during bandwidth scaling can fail. Future targets fix this in
hardware and will not set the flag.

Set the disable_aspm_for_retrain flag in qcom_pcie_host_init() so that
the PCI core disables ASPM around link retraining.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index 3b30e483874d..43b91c9e0adb 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -1522,6 +1522,8 @@ static int qcom_pcie_host_init(struct dw_pcie_rp *pp)
 
 	qcom_pcie_perst_deassert(pcie);
 
+	pp->bridge->disable_aspm_for_retrain = true;
+
 	if (pcie->cfg->ops->config_sid) {
 		ret = pcie->cfg->ops->config_sid(pcie);
 		if (ret)

-- 
2.34.1


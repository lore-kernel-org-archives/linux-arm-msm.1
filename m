Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128231;
	b=M3l17g/8AfjHuBEL7YY69s+7dMxQA/jORtzI8MxPgKS/mW1mhK8xVVDly4OIByP1lx2f
	 ptV8H20vZomPYWkB6+7BvtP42K8AMeSvbCGMmmczc3c2L9ZQlkKuKRFCp7ZMLDI+eG8bb
	 hkRdEtQxAjAw7YQkXLzXVia0MQeExOhz3sWD3wg7alLPqYkYkuiwK/xj8AFx3KCVQ11hv
	 23dNHB7U+0ZkxB8mUL3f4F77pVWlSgxZKmxBTyGf4A6TT/MYjs2bK3EETarRCEcBf4Gdz
	 rpFw3ZouJBgKvgvIN3Co1ETJwMKOJevszRIJf4lC+IMfWiXO8NpI23aYBIy0p65Nt1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fwP+8t9m6ic9b/h7pqF/A/2JAfRtw9KF5BKGMzZsMk0=;
	b=fwdF8aw0b3bRIcyftf27txf38K18ZRmS6A1SsA9NTZcGyCqDtS7DFgeCqWP+3M59xEC9
	 H8m42ZNeiy+sityHRIa8N2bLuLrMVr2LSoSa7jsrlZFZdtSHvCuJKs2kmkvb+QT4HtoUn
	 xxaFtV51WdjG2sNcbOMPRn7SFy8JetFxqF8xVCnEyJJW73hxOWxCgr5b7y1ZvVuuMGXcD
	 Wmf88llM3WG7MEwnygveaTxNK39RQ/+qZXSDLUoHZfqVvej+vnSq4K8zrNT7GkwYpOA22
	 FwzAEbx1qahuG8DhEgdk7lDtN/ADACy6dGb5AtWodP9WY9xcU69KW61H0wHMV3QgWmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNy+t1Vw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iaG47/5A";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B3F606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B3F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNy+t1Vw;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iaG47/5A
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7ps1099035
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 11:27:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fwP+8t9m6ic9b/h7pqF/A/
	2JAfRtw9KF5BKGMzZsMk0=; b=hNy+t1VwtcFoeMXJojsSFXwe2Js/19cpfsAC4v
	kJzNo9hL+VKOWXQ5oPeM0yGTBDgOreRjHJuNJmCjIGv++dmBYYuKknif6y7UBMO4
	0HFA94e+pluuM4CgtM8X/bNWa1hmiAfj8DbXU7iuZvmPqmEDimHk6w87Nvi6e57/
	sWG75QnIf1s4aWlwc/oAAfPJcEb+XAAEzExmW6Q/7TkWZPwR4pIagg/lRoJ9U/KY
	q4KElaZZkNT+aO8jflX2PSdxYQRFaJ7eiZOikia5Z+mzfgO7BbJTqQJJgijoeoV2
	0Svh5zysPDMFz++yJD25KpKsJHlYlcAmPsrpbBPG217CelYw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg8qcd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 11:27:54 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b59be340dbso2940198c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 03:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124473; x=1796729273; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fwP+8t9m6ic9b/h7pqF/A/2JAfRtw9KF5BKGMzZsMk0=;
        b=iaG47/5AFt9WACsvLZdzNSmxaGPhetPy/q/gdWpajWoYJHOrhWG5VUznLvUUdVisgM
         +MswKzrZIc02TVtPbxxcHwZLb3CNuTddug4LL9EryBS0zSpXzzHmQNK1q0UzdTbXFbOy
         /CglJ+R83q2DlIFaCudrOfQQw+XMCMz6u9FU3f7Bsa1tVhJLFEihXpr0MXSzGE5/jUV9
         uXYVM430BLJ3FHB8jXTbJyVWX803bIHSTnERUAyCpPv1KyNwYvcBYTU9xn+9SBkunW6z
         WWJ4jkUByJslKoQUuYv7LpVpd4ub4h3Fdn5tjMVCy1HkCFdygYDT07T0nQGcgEQEHHob
         m1JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124473; x=1796729273;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fwP+8t9m6ic9b/h7pqF/A/2JAfRtw9KF5BKGMzZsMk0=;
        b=T9kfmDggGwrZX6XMFU4gqXJIBftMimFwDqPfkhPxaqGMHvbWnSwxMrgOmjz//1U4Wa
         3dLlyXrIZAKgmjJJFFxU0mGFXYm0El9+l+Y8n1weA/ALNdeMXEEtTRWNIHyXftyD/+wB
         nwuQovlmpJql3hu5tBzCOmk+Gpq1nyQsFrdtGZOBjDt8KOT99Ss0eNpwCmkZk2hdnyNH
         w3my53SjrnpVPGcDAFUNRoCmy0tjmzdT8+6Gf6bamiu+2UP7q59KbAnk/W+oweKPJ0lx
         8rWmJHRjW5np532JgyLgQ1OCQ66p23R6bChHSJ/xV9JsBwoAh9N33vTzmKrEoEk5ab81
         uS1Q==
X-Forwarded-Encrypted: i=1; AL+hErGHEdnZXEWHBtiOMpcsFVOcPS+x5Q9mfm9DalQW1hjH/T9R4HnnN8WYieKHN8SQ6XlaZMheRx4VAIX5C35g@vger.kernel.org
X-Gm-Message-State: APuU4Z83LOjd//eGd4lQUhlw7i63IzdhkX9j79tR4YhDlESMUFQg2EHf
	r8HwTmX+1svRbIx+hq1aeOE6KA11e31M+66ALHYpaLwGbjLqPeqW0at87jWKNmTlarGrcI0m4pa
	ZxFGpqMAp1nB+Emo81DdsZTnQBRgLM7np1jAysa4qWl1mhPZqCY5ZX0cuVR+XDevPmqdu
X-Gm-Gg: AZFdTZfpklIE91P4NuhAKLD/Xf61eVau1jx6vU0H8J2qgqOlVmumISlllAUweUWfM/a
	fA2h70S/zOl2b1lZu2WZAIMDR/mwE/0mCqF09+nXgW+sN83uTHImP2/LQzet2HbMzl+j+l+LTN5
	nTfiBZI5Cr2IVolGYrpjfjGwXJqN0b/aa6Z25tWQZhH8aoJ1T80xImL3oZj8mwATrCnh00UzJNt
	xuNXsQo8SVR17vsQPmycU4H4p8pdywr479OFqgdcDZbHs/L9cgcbKwb5eEJ3p8wseoq0mowas4X
	6Z++rVC5Qt5ApW4EtRRBEFMtqVaK9/+xl1a1X8xHFYxQeZzPTGpsQVQUFwOzTSRVzSWSwSTA5M/
	WFB97bO0/wA78rn59MVnC7sFhmTNdfL620EI/ZQ580cbyBGkNNtJRIYnWm0+0Z9RM8CnZeotcZb
	wprPxb/mEY
X-Received: by 2002:a05:7022:45a7:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5568c7032mr51385119c88.20.1796124473202;
        Tue, 01 Dec 2026 03:27:53 -0800 (PST)
X-Received: by 2002:a05:7022:45a7:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5568c7032mr51385082c88.20.1796124472706;
        Tue, 01 Dec 2026 03:27:52 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm79374533c88.0.2026.12.01.03.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:27:52 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:57:46 +0530
Subject: [PATCH] bus: mhi: host: pci_generic: Avoid graceful power down
 when device is disconnected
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-mhi_remove_fix-v1-1-261efe960338@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADGvDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzMDYyMz3dyMzPii1Nz8stT4tMwKXctEc0ML86SkJCNzUyWgpoKiVKAw2MD
 o2NpaAMmSR4NgAAAA
X-Change-ID: 20260326-mhi_remove_fix-9a7187bbb275
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        ayiluri.rashmi@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796124470; l=1584;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=M6Tw2w8A1UElFnIN7I1jmeSAtHMndX3ekfc+IcubIbs=;
 b=XwlfiqTR0qZIdXPgdl1UZrsqVlwkQCnI7GAJDEYGz87p6gT3WZgAsu0gacBTetkYSMniltO5g
 unVWcllK5RxAzb9aBlQfS+SmJO+lvbNVjEVSEWzsFsgC/6Nqd9WYsHG
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: xBZynKKuNsP_TeoP6BGtVyRSCHffJ6cw
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0eaf3a cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=MXGvhfJtNsboA4ndukAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX83J5F2Gls2kB
 Ifkyl0/jzvVdWg5ZoZkVNqooYv2GHVyh/dIZByD2FXRsU6UY0H/JXfqyLNYy/MiQzmTYIn4DwBi
 81oKnZR48Tqk2Xs9/2LPrfrtIUdXnagxQ7uqxPebu6eWuSA3xYOAQFrCO0frO/1BXh5YoBwTtaP
 g+RIMALKfqGt4+ryhBUGPAZiySKi6dHVvPu1vgFIUhdweHkUlO3Cj24bY9M76uNa9S49MXT1A+r
 4InS0YVCsUisDHWVkqL7IcFfhpLs4KmlZd0omqQ2XZYwsNj1GMIEPe3xamIZBYxYr9vxtJhcPJ5
 ayM6K5U3Ik9hgSuzSMvWdWlI68ZTqNAWRiVPrVbfSU2nvDq8TyfYvX14hU2PJWuCD+EXWtCHxhJ
 OwXXi1MvggFZ4PfoHNuy3BmUmoxrkJfk1UmcItijuXDzI4vIJOyEv6WF7JQFe6EDdn3/ygYe51m
 sZjz6zBsbrsYrt3vgVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX1L1xziOdWmbN
 ac3gm9+0LQBJNkM1IGhZ0sAvnXTLOBwgrwH+doXgIVbAWBEwXIOGNGJF2JquYPAOwQuZ8p516B6
 SyODLFG5ACPA56CXs5JAqr/3LuG2A50=
X-Proofpoint-GUID: xBZynKKuNsP_TeoP6BGtVyRSCHffJ6cw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010045

When PCIe hotplug is enabled and the link goes down or the device is
disconnected, the hotplug driver removes the MHI PCI device. During
remove, MHI currently performs a graceful power down, which involves
accessing MHI registers. If the PCIe link is already down, these MMIO
accesses trigger AER completion timeout errors and flood dmesg.

Avoid this by performing a non‑graceful MHI power down when the PCI
device is marked as disconnected. This prevents MHI BAR accesses after
link loss and avoids spurious AER errors during device removal, while
preserving the existing graceful shutdown path for normal remove
scenarios.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/bus/mhi/host/pci_generic.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index ca9ef4aaa014..6db7fd2bed7d 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -1512,7 +1512,7 @@ static void mhi_pci_remove(struct pci_dev *pdev)
 	cancel_work_sync(&mhi_pdev->recovery_work);
 
 	if (test_and_clear_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status)) {
-		mhi_power_down(mhi_cntrl, true);
+		mhi_power_down(mhi_cntrl, pci_dev_is_disconnected(pdev) ? false : true);
 		mhi_unprepare_after_power_down(mhi_cntrl);
 	}
 

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20260326-mhi_remove_fix-9a7187bbb275

Best regards,
--  
Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>


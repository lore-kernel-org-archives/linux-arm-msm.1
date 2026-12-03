Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294201;
	b=RiBEUTP3Wqr1u7VZknMlwyACQ8gs+TRt5P74Ls8CEHTyH7i1A2TAfjQIKGIVBqEfGb1s
	 n7K1ZmiMTzbqCg/qUcljvJ+B3DFJsds/4pGAX3FTlIkVt4VCh7qVm8/ITKya3Qnl65CVE
	 Fc5UZmIABkVRvVxn72MfNU9UCK1qri8BtUEeYaBjJELZdOYVO7YKlGR0Cprc8TjUf5FFh
	 GVD3P09b87xQtkn0bfAIaRbznJ1cPQOe/DFNW40lbDMdH2UKpONKtjg/y0HOxHlWfrWm/
	 cnxzBqDQEIlq9IjoC61TPniHul+PzuDXQONIgYnlv8TEUVN7yruxOE1mWmZMebCkgWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zDgV27fnK1GLm+iaP3KMyAQERPkwd25dNyMUgrpVQMk=;
	b=hWarUYATh1EAzAqcNH3f7zV44ZDffcahtOO36H4fnYu9ctctzNQ+fKpLshkDGBuNPQX7
	 1VNMQkCE4zlRIjKvH0LHPNjyUaqqcjP7G8OY5wjLaNDN/uGZt5NTZQGcnlHO40wjeao4E
	 5E6i7wYVrpdnfN0KY4OMziLD4XhAYJH9MBoIbrzkYtJxKE3c43Mke3NZc6yy/8hAWUH4j
	 F3Tq28OFt1mzYISWJqVcDUeaYHDfFiWP88DK2RAws+04y0+ZfMJPqlwejZW/XCc3hb5Z/
	 WUnEkVl4o84R2Zq0KXruGc27QWHANYMJuQbdOyd7Qkk9O3cYZ+G5Eef4/1ehX8TKCag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=prrFzaJo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iu4RMNAE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9AA606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E9AA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=prrFzaJo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iu4RMNAE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGEfS3603766
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 10:36:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=zDgV27fnK1GLm+iaP3KMyA
	QERPkwd25dNyMUgrpVQMk=; b=prrFzaJoqlBq28p9yW8ebRhsVD0d1iqcG8Uyxd
	ehCPpI5MYo1i/MxY6SwSVZOA3KcoYv8hEkycyu6mjpgnUCLl/PItaNbzrIc3O2hb
	+WDo6SaHpAaTiKWBoBCnW+LYe6hOnUYaFlTrDj96afhgvqQZVno53H2UEIA/33mG
	FeqiLr2dEf/wfy9TKfAesNDfUvtEFZeh0DqUGLB9punNsNrDniCgrpiYxKlMf+I/
	jY6SyYn43ZDuOm8ulwtDPIO3oE2eIk4qy0dUFGhcdHWYupvDJyzMLemBJIdpUiMn
	mbTLRYYDO6J/T/FLGiKeaUKRzYbMhoLTAhWiSEo+Yy8G/msw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c98rcq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:36:39 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b6463f95a4so11393247b3a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294199; x=1796898999; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zDgV27fnK1GLm+iaP3KMyAQERPkwd25dNyMUgrpVQMk=;
        b=iu4RMNAE8mGtZPnmOjFn8TogxRTHTOB2C2ygyFfAr+I7DCUZCheyC29c5Q0n/E5F6Y
         89MtSHr16+ZoO+VI1dvSq9z3EBwbuFt0DW0wS9YztGPebE0CohUGnbDMNDO2LEOnzava
         W0mQyB9Dvb2uHizyPIN818IQciAl3B07fddNAx07KG+vRlSSMZxFOe9cj522zyYeJm6L
         YAk/Lo5uo7jalGyqoimaE08RKFdnnitOaMFIewfq3LRZ98CQlKq+wBnjRdwR+izWjCHk
         27HY0yeP4MkmveCkd0ifmKwaMBhWJ/z1ysOGSxmrEkBgQFW1C46ZwZW1wT1A1np9yGeO
         2WIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294199; x=1796898999;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zDgV27fnK1GLm+iaP3KMyAQERPkwd25dNyMUgrpVQMk=;
        b=qGA5VYkvqCApRhz1KtAOqtDR/oJxTY86gDcjgoD7Iu1X84OO+idjnEY/p2bEXRNE1M
         Z23tMdy9RE/jLMeWl62XSD/Cpk1ZMSiGYhosN40cWThkt0J4FKnV29RBrlifdKgJJPgj
         7srp+18PSCAvBylO3xeFjR+Nmk0v2hhf8EYwden59mpzjNHJxc2O3zUabGq8GQg/D9p4
         PRq+0iRh5Hn+IyK0JoTkz9idFH2DnoIpzCsyhWnx+15Z7zM+s2dBqtg0DfF9KR+aXriM
         TtH4zrrj/FWzm0j9ZlXVdPzDZUhLDJA2rVN9x2U99OgmlHTsz5AozPt9b2K4MQJOId6a
         39VQ==
X-Forwarded-Encrypted: i=1; AL+hErEqbrYpNwcvNBNMrfHBu1jgTH6uAjKPCinXDYsry8C8bVSKRE7avB7D/SYBjgoYY/6/5JTEXL0gMTuJBMjF@vger.kernel.org
X-Gm-Message-State: APuU4Z+y63CUTY7MV35sV3nBrWQ9vXIUGu0Qte86KTCajcZOiza/jveh
	8sMKQOzZd+/qVTMpbtg6KfXOkfpuk94cu18rTOhoitGMsImyJO83ElTUSJpD11aj5ZEPjD6lWL8
	w7F86z1ZeqmaJ/L07bttnIOBo5Y91S3ER6JHtUwh3OVza4ypIZaU4u/zpRNwQxIx23nLh
X-Gm-Gg: AZFdTZdnwlajD+rfgLyPNzg/gSh5vgBu8npXjw+23eJ4gsAYFOWRZruf5xGHeMSiOLt
	UnLS0nkgr9726Fz5Oj3x/3Hh5eR20CrHhmwqqz4SzK5a4ciRi+aNrwGApxsmFHws0tZPUkge6sh
	9TEhZ/PJeJqtVlKGNYnLVY9XWvJcSlEe0TBxURbiM+nqI/0g/YQBw9+fGPHpB+4i+DulxzHK0tT
	mZEV4rQ0NxN7tqV+55e3k/Fb1kzhiLooLAakj4R/7h19Of61V/XTLAOfL0CGawkBRw3BYWeMXjj
	XGEWw0O8xcUp8dF6gyYdXRQH5dkQi3N2uwtvgjHUdOBCRL2YzXez3f1Q1xDPExiQzRPR5v4/K/2
	sWIC/vr/6TQX2RmqWxFvHllI7g4P1rGeGkQXssw/+MgsQjG2iXsKOU3qwn4oZ7Qx06jc9KC9sXO
	F7
X-Received: by 2002:a05:6a00:21c8:b0:89d:f19f:5dd1 with SMTP id d2e1a72fcca58-8c87c862aadmr41329037b3a.33.1796294198905;
        Thu, 03 Dec 2026 02:36:38 -0800 (PST)
X-Received: by 2002:a05:6a00:21c8:b0:89d:f19f:5dd1 with SMTP id d2e1a72fcca58-8c87c862aadmr41328990b3a.33.1796294198403;
        Thu, 03 Dec 2026 02:36:38 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:36:37 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v4 00/10] Add Qualcomm Nord display and eDP PHY support
Date: Thu, 03 Dec 2026 16:06:10 +0530
Message-Id: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABpGEWsC/3XO3WoCMRAF4FeRXBvJTHZX4lXfo/QiPxNNqRubr
 KFF9t1NVlAEvRk4cOabubBMKVBmu9WFJSohhzjW0K1XzB70uCceXM0MBQ5CAfAxJsddKtxN3Al
 lELzcalKsbpwS+fC3aJ9ft5zP5pvs1IjWOIQ8xfS/nCvQeq/lAlxwwt6KrbQezPARc978nvWPj
 cfjpg7WDhS8EyAAnwmshEZtlPaq7xy+IeSDABieCdm+kE4aLwhtp14Q8zxfAX/4vPVFAQAA
X-Change-ID: 20260911-nord-drv-dt-d09b21f37ae9
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=4758;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=JHxLEeMzPYZwhRA+v30cMnW+hRQ2TVc7nv+BcqXs8G8=;
 b=JF6AGN5nvkWlI2FxYbye/QbY3q1yU5cXr3g3fWrWRMno7V0H7S1YFn+AVJmugitovPz5AwCoN
 2r/PR286I29APhi5GlRe5NsvkOSkp747FVXSghsZNl0NeSruWMNbbqm
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b114637 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8 a=COk6AnOGAAAA:8
 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=VLagYuF82rudLD4T15cA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=TjNXssC_j7lpFel5tvFf:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: nM9LgC3yCleX0RrrYNJVStZQBYa_xq07
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX5B3CO4D7J1z9
 By5N0oB8JNvRJQ5cHxGTZRcUQLrDyWMnCRQN5D8ChBOD5W7+WPNXvnKbugDSNPnoHRuBBaPQjR2
 ZFrFRvxZlk3CapH6l2a6+vXyhmf0ke5gnBnj60G7Rq1dtWeD2NifBCLfP+Eugwqhu/1qYXi/m4D
 cD4gEOnq8jVfIvgschbPdfcDd2SyF1H6y0P4KeFmtA52F0LQwro6K/kbvPdWU+AeBS9zHvUtm14
 axgpte2I5oqO4OAHeWlppMehqdhmgotRmVd8pBNAZf2u/ZqZJTTqIqJEwlL+4dqQz3BFZ9RPMNx
 W78jjKLcEJ4Ddcj9HDd8EfEkeZUdnG4SBMD1+ySQX5r+qclSXMdgxJ+bG/YBeKUYmP9pa7Fthpn
 ZyUk5WNWJWWsyNJeLLe+5P6Aos4NO0Onapg0n8ABGR4hXmdkBftfjley9O4OLKWfLtMXbCoPXds
 f/2l45dQwqkE2QyXD0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX9DrIQnu+uELu
 QoiIoHN0NtyzIdgfeZAz4QZQZvXVq5U+iU4/LbwWMnGEYHC03LJ7quvod9wneVf10EDETzHg9DO
 uJ0+S8yB4DGXcWl9zvu7Ye0osW6UJBw=
X-Proofpoint-GUID: nM9LgC3yCleX0RrrYNJVStZQBYa_xq07
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

Nord is a Qualcomm SoC with a DP-only display subsystem
(MDSS 12.1 / DPU 1499A) and two independent DP controllers
backed by eDP PHY.  The PHY uses a different register layout,
PLL/SSC coefficients and TX signal parameters compared to
all existing SoCs supported by the qcom-edp driver.

This series enables the display pipeline on Nord by adding
DT bindings for the MDSS, DP controller and eDP PHY, DPU
catalog and driver entries for MDSS and DP, and full eDP
PHY support.

Tested on Nord Ride SX board with one DPU. Both MDSS and
DP controllers probe cleanly and panels render correctly.

---
Changes in v4:
- Add Nord DCC calibration. 
- Program AUX_CFG2 and TX band based on link rate.
- Drop the Nord specific header file and used QSERDES_V6_COM_* existing header.
- Drop the R-by from patch "phy: qcom: edp: Generalize power-on path for per-SoC overrides" as 
  the patch has been updated to add the voltage and dcc hooks.
- Link to v3: https://patch.msgid.link/20261116-nord-drv-dt-v3-0-e3d3bf0e2c49@oss.qualcomm.com

Changes in v3:
- Used the SA8775p desc table instead of adding new for Nord (Krzysztof)
- Add the bindings for Nord DPU (Krzysztof)
- Split the patch "Add support for DPU 12.1 on Nord" (Dmitry)
- Squash the edp patches into 3 patches. (Dmitry)
- Link to v2: https://patch.msgid.link/20261012-nord-drv-dt-v2-0-a2ab9af954d2@oss.qualcomm.com

Changes in v2:
- Reduced the PHY patches from 11 to 7. (Dmitry) 
- Removed redundent comments. (Dmitry)
- Addressed review feedback from v1. 
- Link to v1: https://patch.msgid.link/20260911-nord-drv-dt-v1-0-e25c073cf1b6@oss.qualcomm.com

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Kuogee Hsieh <quic_khsieh@quicinc.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org

---
Mahadevan P (6):
      dt-bindings: phy: qcom,edp-phy: Add DP PHY compatible for Nord
      dt-bindings: display: msm: dp-controller: Document Nord DisplayPort Controller
      dt-bindings: display/msm: Document Nord MDSS
      drm/msm/dpu: Add support for DPU 12.1 on Nord
      drm/msm: mdss: Add support for MDSS on Nord
      drm/msm/dp: Add support for DP controllers on Nord

Nabige Aala (2):
      dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
      drm/msm/dpu: Add missing INTF_9/INTF_10 interrupts

Ritesh Kumar (2):
      phy: qcom: edp: Generalize power-on path for per-SoC overrides
      phy: qcom: edp: Add Nord DP PHY support

 .../bindings/display/msm/dp-controller.yaml        |   1 +
 .../bindings/display/msm/qcom,nord-mdss.yaml       | 403 +++++++++++++++
 .../bindings/display/msm/qcom,sm8650-dpu.yaml      |   1 +
 .../devicetree/bindings/phy/qcom,edp-phy.yaml      |   2 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  20 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
 drivers/gpu/drm/msm/dp/dp_display.c                |   2 +
 drivers/gpu/drm/msm/msm_mdss.c                     |   1 +
 drivers/phy/qualcomm/phy-qcom-edp.c                | 376 +++++++++++++-
 14 files changed, 1338 insertions(+), 19 deletions(-)
---
base-commit: 693de981a44b0e7e3b6a73f0b0bcbae9c8d068e6
change-id: 20260911-nord-drv-dt-d09b21f37ae9

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835544;
	b=uenioz3/Vi31un7r9YOjx6FQ81TaY9QU7D2KWtO/rUBs3SEAbwaV/tKwsU4Sy2CGGzDT
	 k0wAaL19a35NAX5bvnkFcZSDIvnhBPTcFapZ1MqEWk5SJo5JqFReEADdLSDtfdw1AjXvA
	 IVz5pXO5RPY7GJFV8YkZ32PxnD5bX5I9pMTDUq/d38SzymInEswB9OOkF+unQBk/703aD
	 dF4kE9JCPOtgykrdvie4acgSPJsnU9p4D4TLeEfWR+TF+a69v4HWn9/8usYIJNuZpMDz7
	 oCu9GWHcA4dZ1GP7mZvWDM3z0Uvo52oNYxQ1AfM+dLDeeuDX1bRA3ac0ed6O78q7rVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835544;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
	b=qu/E5qNiCh2VmemOsOO4TcVjanyKxRyaji2JkUNXh2UTrnoBAug5hsWgOUqE2gOwlOaX
	 ZGN3GA9GI32EGFezx1qZO/cD/t1TqhQpGLzOFOO2lAYxWl1yvBm7DR0Yd3eJZNrjHd2CZ
	 WaWvF52gx4pRipxh5Bk57UeM5tCQwPBX6eOKVA7nhvZ8MV9lJAZc5hRPCOu8PRihl2+gn
	 lwSSOJPiy2zmKp3DsXB4EE1NSblUQHHuNt0AaLcXGAVseM3sqVfugS1nrkfPS1aiKf7cJ
	 NsburinAaRcj2N1F6XyZMYxei7NPJrwaYeiIBS4adX8mU/NKyM8AM9JgJ1YhbUj1PAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJcwpvnW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0pRXxcV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C43606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C43606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJcwpvnW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0pRXxcV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6iB4C380842
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=NU7FwGqzNOuJBCz05dj2Az
	VsSV7cGQBusW2vdF0svwU=; b=WJcwpvnW67e25F5yjeAPn6L/7wpGwz7uK+atHF
	XVMXQXf0ZsOBBLA4FGZO44Ed/bocT2OWDTUOENZfp1djv1kwCwpeUs8NwV1AstEA
	4MervK/IrjdFt+AAtqAJbqMiC8eAFtDqLMDuwLvQZ4NFfXrOqlUgXuHLZ9KJ2i98
	2EnesFol9JcEG8E4RGT16ByLUYgUPJ0tIYUzb0qQ5zbd8YTbMgs+BZUZShIgqBVO
	w8tZSfj9FKXgkO3moAMIogiDxb9T/0ycJGpRxcel1Bd3JDxdNCaLn2vo9oxjq9SA
	m0+WXvzy5p+SUiMn1CfbDe+jYn3ReqzTO7Nin8Mlw7BDKw8g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rg06a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:42 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso6617812eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835542; x=1798440342; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
        b=R0pRXxcVZZ5y6RE2kKsWi4UdifD2NcHV5/b/AEDq/V0xVLbs54EZJdeqOMhtOfCLUr
         5OXtABoKftFZSUxOiryGlysZs8FZCr3xibalfj6tpq03wJF7BuvAwIQprrARiNT723z7
         2BlnP7LGJLGYTHpGRULLSJ6UNcJF1Ma50bnHGvAYarKEnQvTSQXiToUmnJxMGR0FPwX+
         eDCDeYB0rWGEJTD/KVONATsvohVY+GNefEhm+KdsjrChl5CzXmmJ2U0QNdQAYwg541+6
         fmtdCr/o8tiJQjyRwYIn9usZA5dyoKcBawFXX68I4gT5/HAfVy+Ay6XvMk4u6Gx+Hn5C
         iaLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835542; x=1798440342;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
        b=pwoz7pqaHY527ID9SoHQr96/DJIt3B93vLK30CutFYS2OxdVnh4FGT9tLqCs0Q9QKt
         a9RWvt+7cwDuN4I2ZDtbWUkcDN6j5Ebeupcxd2DZHY8MECKUT3R9hl11hNu3NfOWHJQC
         UiCXag+Mvh7Mt0wmxmzXT986DoJnjUgXKBsln9KWlTDJAg3zuzK8Nv0d1+6+6xyBDDI9
         TueFaJQKFG+jwMsL+Z/Lvk2Ykbum+DTpustrr4sV7nnszhujhrISH0NPFnXulVxZNHQU
         DH5pisRUHqM8qKQkEF6+ACQhUiJ2pK/K8A39k/CjxqWKyvSOLPsnW4Z3kXTOdcVWGPSd
         verg==
X-Forwarded-Encrypted: i=1; AL+hErGaY3Z9ZC/uJUKeVw5+Z3RUrP2FhW38r6bZkMqDvlI7fiiAaMiNSJJTkW3+649dYw2qiCsFw4L+pywNO7yD@vger.kernel.org
X-Gm-Message-State: AB4q+uHv/4+SgeX6tudar3Kufyf7nOnGaDpKHJZOTjHlkWvIznjmjEEP
	yliUgCxY1yBB4+3QXwg0JID6JOZk20giir6vHF8cx8vihTAjnFs8ynTllptJsJaQhGgXREfzf2L
	2b4r0nlU3veFrVM/WPp5kRm15qh3r8Vm7w6xpl+nxuRNN+ubjEWHYvlDEhA2/dSMbEoem
X-Gm-Gg: AZFdTZdQ+xQNQxJSia6DH1NTXnfMdl/LhIYLzcXDfgEj/Xp5q0dr5BJ2142cGIcEvRi
	XaNX1e4jnyIM59i+GNwKazUYdGBRAEGTGK7eE5RWKwWtJw6/UIkR7ft1SOpM4xnq171Oh5MMErG
	D8ICGu9A0ZlEY4boPCecO9dNm7qz9nx3gjvLXZqVTKzpGsnNXAEEg3ZxGN/UGMJQKTuDej9RIc4
	8KvA2egA0tM8TdPn6FuVX8/VHckvgewBwSZwc4SZ5DY+sMBq42co2GNLRi6E1W+ZpQWbhEhBK/h
	cUqhfuyiVzx4dmwoO0NOkrry5CwI0TETmUxTXL9pcCdBPM5DLUovJvnjYn/idpOJ7mSPKEmQGZs
	ot3Kkg8wK0A0LZIOuCNeok8tz3qokbh5GiKsmEFuWaYnaoPukrmhYFVHZoiliwB/OrYBIwD7nCC
	Bf0fTj4uazCFVfdaG3b8z+f/GJI27tPPmCyrVnbvqU6OO7GhdMQLPqK8e2r5yAXazu/+7pinTha
	G5JWT8scG5aaTFu9A==
X-Received: by 2002:a05:7300:4311:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38aae80a643mr4776779eec.12.1797835542136;
        Sun, 20 Dec 2026 22:45:42 -0800 (PST)
X-Received: by 2002:a05:7300:4311:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38aae80a643mr4776746eec.12.1797835541652;
        Sun, 20 Dec 2026 22:45:41 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:41 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: [PATCH v4 0/3] Enable icc-clk support for Qualcomm ipq5210
Date: Mon, 21 Dec 2026 12:15:28 +0530
Message-Id: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAjLKGsC/3WQQY7CMAxFr1JlPUFxmmRaVtwDsWhSd7A0tDQpE
 Qhxd9wWwWZmE+lH/z3ZvouEkTCJbXEXETMlGnoO5qsQ4dj0Pyip5Sy00g4UlJJCkMZC3fnKOVe
 1gpvniB1dF8v+wPlIaRribZFmmH8XXlkwC0/n0WpQMoNU0lv1rdrOo3FqN6S0GS/NbxhOpw0/Y
 tZl/Va8R8iaUaid11CjtgH+QcsPys0VLRk1GEzVNc7a2v+BPtatIo4XPsm0riZ8k1DOJZq2RY/
 XSb7EFROPJ4wNuZVMAQAA
X-Change-ID: 20261013-icc-4519fb86668d
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXx3EzwekCBXdP
 dJSqAoo8n3X4vHtcoQyE7TbO/gU6kqIVgfammWC0cHWPj1HaA+cCk+4raoLctw3WMY3lfMBdliM
 9Tl2oRk3MWrI1Te+bj3f1Hc7J6CKccnLXsfkbxR7uJNr/Djx+ksZea1kDONPFoOcbuMGGzSb9J4
 yZneLab/cZOGj4WGIlvIp4hSUb0rKChi9sgfFfI7Y7mrYss+N7qhZVlLjnEaMsrdqZ2Rag+OILK
 brVz1LNTXXhOMgF9JKIvKDsAAQ/lDQdSdu4n2qJqNHKLJptIiXyYelZhEJ/4C/XWxt/ZvJru/al
 0ygh4Q8UpZi+nougbJ0ASsMyG4tvSPN1mhHl8Qe0NDL4tRyN3ju+6j9BqDKSmvAvKaD4OAm1zcA
 K74fup/sHnpAZ/Cml6deYCKR4vw+YzRD/u9uFQjPGvtZNxw1fPOQfIb9KuLI7sAPEW/IDTiqMXB
 WYL+HBBCm6c7ZqfXz9Q==
X-Proofpoint-GUID: 6qdWP0tYCbD-Vc-kzet4L6mtcJOXfe7k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX0weEE+7MZcm2
 vxgZewI2c51QsNpnvFo80FEwPlVpYUPO8Z7UlsM01vrHfm7yXMZ9rlvW9Bt0ubVfUkiChJCUD26
 FjpQDEs7DrxSbVcB+i/Gsl3IoYsab4M=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28cb16 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wl81dVeC2YmWyYG1D1AA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 6qdWP0tYCbD-Vc-kzet4L6mtcJOXfe7k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add relevant master/slave ids and update the gcc-ipq5210 driver to enable
icc-clk support.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Changes in v4:
- No code changes
- Missed pick tags in the previous version, added them
- Link to v3: https://lore.kernel.org/r/20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com

Changes in v3:
- No code changes
- Rebased to top of tree to resolve conflict with 04ec4c08f276b (dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC)
- Link to v2: https://lore.kernel.org/r/20261013-icc-v2-0-196b219e25c1@oss.qualcomm.com

Changes in v2:
- No code changes
- Rebased to top of tree
- Pick Reviewed-by & Acked-by
- Link to v1: https://lore.kernel.org/r/20260514-icc-ipq5210-v1-0-b5070dfbe460@oss.qualcomm.com

---
Varadarajan Narayanan (3):
      dt-bindings: interconnect: Add Qualcomm ipq5210 support
      clk: qcom: ipq5210: Use icc-clk for enabling NoC related clocks
      arm64: dts: qcom: ipq5210: Enable interconnect capability to clock controller

 arch/arm64/boot/dts/qcom/ipq5210.dtsi           |  1 +
 drivers/clk/qcom/gcc-ipq5210.c                  | 16 ++++++++++++++++
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 3 files changed, 28 insertions(+)
---
base-commit: a4dd24199129da616e98d6840b96b652bd7c2e9d
change-id: 20261013-icc-4519fb86668d

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>


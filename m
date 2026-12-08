Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724259;
	b=gGCNdUgnvYIMC34CJH3EtCMYsabiozRtT+OiTc5nh0POAKih3//zrckG4PeZlU+wy6Gv
	 Q/nOrdzwCDsutlxS2fPCvHsrjjnp7TbiTUGT5/41Aql3XqSIL48d2qcg2zBTk7v4x8qA3
	 v1qLMDgjT2c36DTPhQAqxm8YLVOpv0C5/HEaOam083nZ4z0zTpF+L/asWG7PD3c8eoCEk
	 GTlehF8Le+q5JZ26VDY0RIxqh1sAlfN3kHUo4u5RuiaVl9mjTWWUW/f+GaUOFtmIUHVS/
	 q2yMWYcD5nR7fH11xT4nhHbdnzusFEqQc9wX5MTdwl/Ea5dueV/CFWNnhj8vZ6YRRrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3PdlFsVEQjNV06ajaYPSFDyYFHH3xo2lL9EPwIuVAzw=;
	b=ofqc491KxtSJM6nKURI6eyCfFzwUTIlenS6eEh/ycp8dEXcwp5f30JMkjULDcw4G6xa5
	 XpMu6wcajwMi8+4q0AZqLNYqqGbnA0Z42iYVVbeq2IocdR4F+Ez7dOi7aE2rm7A9QoRw5
	 0ChjemdBt2t5saN572MGSooUylEJQee52wyoeyDC+SktCFuFNpbRjNtgVdcpPYQ5H7S/2
	 u0RLwi3mo5peg/OVaslducw7dXlkalzVycPFQWbuqGr4/C1YPUMVe+Z6SqKy9piE7obdd
	 DFNdpYxueEYF51k/sP4lGtF9o5V2vrZnHHwMEWyyga9QBtdWiJKg9ysmGnjz6ejqZVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ShDSMuWJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0MonjOa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D15A606A333
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D15A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ShDSMuWJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0MonjOa
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86KXPf2547746
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3PdlFsVEQjNV06ajaYPSFD
	yYFHH3xo2lL9EPwIuVAzw=; b=ShDSMuWJkYkYAjiwckMFjMMzQx107F4sYPnsI9
	ANwrCb9gKAkukHvieYo/c3nCEn2iIzrghzxjmhpE0Y8Jspo0HucN7O/Asxvc2HnX
	pxFsPa+/hfg6nuhB7WZRHmC1rXjrMgmpOpxH0ajwFvw55AKb4jkKJVSSFyWmOtPp
	P6Zvo3Ks8chc7oPaYAsMXd+P2A9ybo4hb0+DIgsI9BVEjTWoDj2ym62NuvPxqlHo
	uGmVhBRXP8UJgyTKTia7mUYSBe1AVAf1Gf0BTTHXZ4r+1dplfUJWQGNVL8HIFAKu
	ZDin9fzJNMAx1FWjMi6DTIumPw5wiiI4m3Zd+xfBrOxvvM4w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3b4g7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:04:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso4799624a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724257; x=1797329057; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3PdlFsVEQjNV06ajaYPSFDyYFHH3xo2lL9EPwIuVAzw=;
        b=Z0MonjOa4MecRn6hLK2jCDlt+6X6VPqGN6Y4kZSquZCYNYfrmBwoQ03Pns4VypSGWh
         /hCZjXXJn7+fy9gyRjBT1/vtikiXW/5XIJFrrerEfH4siVRDSrRbIdcQSGHFvOkKRfXi
         gjCLBYgRrN0YRC/Fqzz008fh6ZdSy48R1aKnpWKj31g+swPpZtJoEWI92CTjYC6m/Z8b
         HtPQgWSYJ9k0PRdLpKPVvvHStWCY8A9zd65+/LdQjGuDEO4sAfe/9UNMP+sDicnPi0Xx
         WHP7BkWYGpHmv+QG2ZiAd9aAiCY77cVPT7QzZnuEHmf1jxcq+qRPdGqxHMLreBthskTI
         zHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724257; x=1797329057;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3PdlFsVEQjNV06ajaYPSFDyYFHH3xo2lL9EPwIuVAzw=;
        b=s/JRLxfFjo/K4+Usnra6d8yfMiUjCxsvIGBg5gvNfASB4L3LiNDJiQtiNm1n4gLSS+
         TgF7UK4TPfOKTuunt77RQm4HAqIvff86RFdYV8qCGNMAm1xharXFj8sYMy3hnLJu3EBn
         ZMV6HAxixwFfxgJJJ/UoDcPBDrKBJA7a4qrrZx3xh1WZLHcV48nGfJhmG92qt3b+IDN8
         J7PP5T+0AaNxsmbkQQamPTKjlMngdJf6+NTU/2irEy9O5c7B3UGZtCa2xbL2RIQCRVlP
         85mZSjj1ovf8RJeYeash6NJ4QdRAtT9nqIp/VSCow5GoVK8j/01+xpteF2Dwnj1111/a
         V07w==
X-Gm-Message-State: AB4q+uERzu8kUOD8WSGBLxRHzXx9S7ORgT9+3WiVhfBNNixepv2X0yU1
	9LQbQ/SFAjOkbw8K0GaU/94kt6eDIbBj5kz1O931IEpc7szYhgHvOsNzlLqGm/6NWqii1/yLeXM
	GE2E0mrQhP/IP/VDEQr50XnxaxDgF+OkftS7gPsTIVwGC6mcbpHzzLiCIban2jHSXbri5SWokg+
	qa
X-Gm-Gg: AZFdTZfUJYVOABOi8CHcbLznxFXLiyvnl/mg1ILKsdqYYC8814y+Ka9jcRQ6SlnTMf3
	9zMc9Fo7mvd+D84WI6GWY+t8tJL/md/sAJiGaWTRZkGYN375XKCJ3fuvRpQxcdd35BbnrAYc2yQ
	kRAqLk3SqVvjiEwWC5USoMSGAiI8Rd3xuXt48oUoK/WNdwcIotI0NCB5gXVC/jp10yMpVwyXgjh
	QvlxmQr304EGAj3JEHnYmmLHa8UQmIUAatRdfnhvwDlfzNAfIqdJYZCTJQfxL84J7gTKCE/+a3i
	sQV4NuaN2Vhf6pRNq0Ve6ZC3koupplC3uaz7MsxjKCA+E+ewV/J60+Mm2B7qlgY6oM/46ytzFsH
	bxE16THEmliFBKE5JqXlM+1joD4usDfah51jZvsD1GimejAAyc4BlpQsBRgUomcXtxfJgBg==
X-Received: by 2002:a17:90b:3bcb:b0:3b3:ab74:74f7 with SMTP id 98e67ed59e1d1-3b5e0680035mr12159868a91.39.1796724256777;
        Tue, 08 Dec 2026 02:04:16 -0800 (PST)
X-Received: by 2002:a17:90b:3bcb:b0:3b3:ab74:74f7 with SMTP id 98e67ed59e1d1-3b5e0680035mr12159839a91.39.1796724256266;
        Tue, 08 Dec 2026 02:04:16 -0800 (PST)
Received: from [10.213.108.22] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e371f9c65bsm1569962b3a.13.2026.12.08.02.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:04:15 -0800 (PST)
From: Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 15:33:53 +0530
Subject: [PATCH] soc: qcom: wcnss: Validate message header size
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
Message-Id: <20261208-harish-wcnss-fix-v1-1-16ad36317f48@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAjWF2sC/x2MQQqAIBAAvyJ7bkE9KPSV6LDYlnuxcKEC8e9Jx
 xmYaaBchRVm06DyLSpnGeAmAylTORhlGwze+uC8jZipimZ8UlHFXV4MnIg8c9wswciuykP/y2X
 t/QPgpY0/YgAAAA==
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org,
        Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796724253; l=1607;
 i=kusuma.etamsetti@oss.qualcomm.com; s=20261116-oss;
 h=from:subject:message-id; bh=H7zjpfsTYbX4pKUq/6KoYSYKjm9ZBIDzSj9Mks4KnfI=;
 b=TTVJdgmiOFrxq7cnrIyucKLyLszxlcMgq2ngFzniQfIUy0rvwhLhn/J26X3cOSMC7VGUM3aV+
 GKJRSClKLDmB4y79GWtTI0TZufXZ26Zg5fXleJ6FbFu3uyqokk2gWOk
X-Developer-Key: i=kusuma.etamsetti@oss.qualcomm.com; a=ed25519;
 pk=fgP5l8HzvAhEVM1Q1CD+AykWgb0nWHPUKt1k1DpEbvo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfXx6ZFiaH9BKSO
 t4luiQy/DDmEnfy7Zjkc88Y8CPS+Q71YWXNaqwzVV+2cnp4FsuiacGZ37eiXnjjQKdZ13LAhEMn
 vAKNQO3VOP2/q+GlvvP5W8kAMIi9dyQdKiBdELDq7T9d5S4FrqdY1oHenlqPXh+EKG3P+hnHZYi
 YLi5DFUMYt+z7avUaXK4y4rhJwpeSzbuoAqd+LiS+zva4nZuRZqNMS6q4wWtRr/J7UZiFSI3u10
 J1C4pDFy8wkhFkNyqFsk+cYnFy9vIZe7/JtqqNBYZoQLkfCFQ8fNkjkUaljo8PEuHjdQx2lUlUP
 N8fvF9f0gP55nsT+bluOGcvDNyyDVniOU/mBisKFgudZrQL+4j0Dng64IVZ0xcGEPKSMw9Oq3dk
 P238MnYrDWQGU1BSnNxpTwdAHQ3SKCEPTDRWRb0Yfo/anLCLskf5GbgLnvwvfq6T669W3hgjcMb
 YpTG4K7MsHupYX752BQ==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17d622 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=x8wJ-HsOgewZw3GjXdoA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: WgGT7QYMAqVcvzO5iClyNB9iAJizCjbE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfXy2dXvem36SFA
 IrZHVLTjyzfXjonme8gckl20HtA5cou6KQAeRnSeDWbibWo0UWBL5ZDXiG/aPMymWuWo86jEkUY
 IgPpgEadWte6aAMfNbHhVBM6GvMuo9w=
X-Proofpoint-GUID: WgGT7QYMAqVcvzO5iClyNB9iAJizCjbE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032

wcnss_ctrl_smd_callback() reads the message type before verifying that
the RPMSG payload contains a complete WCNSS header.  Qualcomm SMD can
deliver nonzero payloads shorter than the header, so a malformed message
causes an out-of-bounds read.

Validate the minimum message size before accessing the header.  Return
success after rejecting it so that the SMD transport consumes the malformed
packet instead of leaving the channel wedged.

Fixes: ea7a1f275cf0 ("soc: qcom: Introduce WCNSS_CTRL SMD client")
Cc: stable@vger.kernel.org
Signed-off-by: Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>
---
Validate the minimum WCNSS message header size before accessing
the message type to prevent out-of-bounds reads.
---
 drivers/soc/qcom/wcnss_ctrl.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/soc/qcom/wcnss_ctrl.c b/drivers/soc/qcom/wcnss_ctrl.c
index 942e11feba65..19b36353834b 100644
--- a/drivers/soc/qcom/wcnss_ctrl.c
+++ b/drivers/soc/qcom/wcnss_ctrl.c
@@ -128,6 +128,11 @@ static int wcnss_ctrl_smd_callback(struct rpmsg_device *rpdev,
 	const struct wcnss_version_resp *version;
 	const struct wcnss_msg_hdr *hdr = data;
 
+	if (count < sizeof(*hdr)) {
+		dev_err_ratelimited(wcnss->dev, "malformed message of size: %d\n", count);
+		return 0;
+	}
+
 	switch (hdr->type) {
 	case WCNSS_VERSION_RESP:
 		if (count != sizeof(*version)) {

---
base-commit: 1745cacf888d9be5893e00692bbca6259cc46fca
change-id: 20261207-harish-wcnss-fix-6ecaa2ee7d0a

Best regards,
-- 
Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>


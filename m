Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816677;
	b=imBIc8sfcA6gepJlLEXW/h9tc1Sqiju5q8u4YrP20faPbIaj/frtmCvwotBDgLPYaUoy
	 r/QAflcPkc0+WyGv8vdtXHDaGfxqBhiuHgAFW2rfFoCY7aGq8kBIiY+S0EVL+M502I6sh
	 H1U/fOo/J8WEEqlkrvfKVCdiXbxLkYWOGlSTwPsY3vhT8Bl1n/+WrMsXPmBwr2BTf/ew/
	 koaUvTQklrHD//FLslOHPrPNXbGOwHzmF1Vi0N6Nskt/GqtMCBK9BAGSpPxp+9sDmjqLc
	 A4BnjSVX8s7r6UF8wRVhUUxW5GQlmO/f92op4fXkTA06nXfuF32oAhD8A2/hBjAtRIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kdwu/sNBtTbRZ8qB+sh1bu7elzGyPYXvhOY6ULSoS80=;
	b=Rwoi2owO+iYywOlGX0bnm0kSk0BLJJa9LVHqhXdT9jJZqPJveAMFyfPZrxfWFcnHvkCv
	 JwVQH61DRfiu6Oe4GiItwDtt9CBt9GbrzGaXi9IviV1uNXlSyKZRjcWY1RWdP1qdunTUK
	 XhAncAKpHVH37Ii6eqVT4J9Gv3Zwp3H9UPfmbD14656pKtuOJ7Oo48icLxi22ZHmUVOnk
	 fqQCeGt18BfwHL13jvMQH2PunMJo61eizj1lFQ2GuGj9pg0DAoDY7SUWR+jcW5U9mgtV0
	 F3KC1twVU4BWkTaZTd8pPyvvErI43xt3I/x708UPV407GgjKeY+qq4i5WZyEO1qFhnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpO6WTi2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Lp/n3cqQ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A198606A335
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A198606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpO6WTi2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lp/n3cqQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASKs2423125
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:44:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kdwu/sNBtTbRZ8qB+sh1bu7elzGyPYXvhOY6ULSoS80=; b=bpO6WTi2RWcik2ZG
	UKkFgxCh4x+PI9+l9mAoaq6N7sTOLbPNqDqk3EymJZXenMTLt3OrtFJZ7ES27ATF
	ekrQgGlT+D11XIxA6zP6DRwMWf5jBsWsERTjmq/+YNgOjmklDxI1s0oLlAxB1NJN
	bIFGQv3PZhs7/4U+JCLnei8sQuI6pHvhsxV/moXvtM8dmOoPPR/w3GqYMjMweCMf
	K/cC1riNfEyBO+FvslpmAMBn1FNyfJBbd87FOz9jvwOS43zjQct3eHRC7j+4V3Jy
	xu8fnXJ8xBmAqVj0WJwM8SUuROshTbuoKL/GGWPaGGiJr56WRYHC2dC0RXihZ2W6
	2BAqHQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3gap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:44:35 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc10da5ad4so125424137.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816674; x=1797421474; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdwu/sNBtTbRZ8qB+sh1bu7elzGyPYXvhOY6ULSoS80=;
        b=Lp/n3cqQXMXXsKjXu8kvPwKBffdBtaQWjqmLqa1Cq7x96NTXplZQuA+7YNJHVKZbsg
         oyIA+HUpVfGHmbGPWmjQCzpgjqyH7/31ZAgxTAMPMw0UzI6oI2riw8b4aPQh9RbTsOCa
         zDPa19GH3hcRXlcPqT57wZKaKRRhuWyqoQ12ubHkC+hPDM+zQCkD0gV872HkCKxhno8v
         GZT/FbbVf5uGnDb9tEiuDIdUB37sKT1a5Gvqo+BGztkRU7h3XWAZtt9/jkxhe5DmxiGx
         hpGVOS/qFafOdcWTPGZgBTKpbNWsfhBhUPg+btg+CbDi2J+1uWkQfNTyW8EGEVeGnnwy
         5ZtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816674; x=1797421474;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdwu/sNBtTbRZ8qB+sh1bu7elzGyPYXvhOY6ULSoS80=;
        b=HsKrfnuYUrcnS/CUjlM+RrBQlfvl06/f1BEoojt6jQdgPEU4oRD1lFnddpW3aq4jS+
         QJWLWJZTYbo4smCOypg+kh0JYDO8oYx37WuoR/hsF88YN8gciomvnZFIZ/5t7gGUfLEQ
         W5QCTbYh55JOH7RN+9cMkbdvfF84+3nxvLdHMamTu+WOeUBYV2PlrH5uuFWkItLxcC3W
         ae8nUEOOAzXEx/fcgK3V+jgcawefg620mVHJcvOg0B/Brk2e2iU0urajpuceEeCnEn44
         eVJeSFzdvFuI09VDcJFXMUFXvgyp2vu5K6VyBOmEHm6mr9k7v5+P15UmJP3AP2LXl0OS
         7oeg==
X-Gm-Message-State: AB4q+uH4p2kafuDdVr7o5CbkryGO0jtffVNdgN0FYWR3HDRQB9urgq5U
	l8lLnd8ejrYXVXxEq+VPwJ0jYSdh90TGBWO61C/4GN9VYh/Jr5Z4IgjNdTtshTG/BFzQ+ioY80V
	ut06cO02FT7lPRt/zasestRVQYAJIdi7tHHXyg9gBYyjF72+ZAFHCqjpBzejNNI80v6Ko
X-Gm-Gg: AZFdTZcRR4GgoHXBHgOXKul2rhItAexKVJ/vzuxnvandVklg2OE2MhV+Cku5XYzrEMg
	wzRPn3U8alGc7xUotNrD6JkYTWlzfSNp4wKReeqlxeACs0OzxNBHCupDiU9lzithQCvx/m1gi4X
	oVzlBZEceNkwHeAgqfIpz5uRtW3dV3b7+Qc9Ker4FEeoVvymC07H3QH8TkCYZLkV4C64j9E5xla
	vjcoW5P3CONOrTqsiv31Shj+tn/JBAzR5pIn9vzaKJICTnWNv/2dE8igvK+YmbqtLQPqrvQ/1lY
	E80fG9PPZVO1XhpuMD7uB7ZFoPbDIcZ03k8xwbGNlqp4ooXbVHQoIMY0lFEA9wNZb/bRlkA/ADg
	ruNh8FYSJWpnDye49osVyrsAD+b1+sstwM2JNNe9VRXqMhW8iIc1Xqic=
X-Received: by 2002:a05:6102:3e84:b0:7b2:7490:fd75 with SMTP id ada2fe7eead31-7db48e9928bmr704560137.7.1796816674170;
        Wed, 09 Dec 2026 03:44:34 -0800 (PST)
X-Received: by 2002:a05:6102:3e84:b0:7b2:7490:fd75 with SMTP id ada2fe7eead31-7db48e9928bmr704545137.7.1796816673308;
        Wed, 09 Dec 2026 03:44:33 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm5721920f8f.45.2026.12.09.03.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:44:32 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 13:44:21 +0200
Subject: [PATCH 2/3] phy: qcom: qmp-combo: Defer orientation changes while
 DP is powered on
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
Message-Id: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-2-b2df06ac46f1@oss.qualcomm.com>
References: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
In-Reply-To: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5833;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=Mgu6w/8aQuD1gwQq6AkuH3iTYKCT3crvcosqCN8ya9Q=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGT8ZfsMJ+sZXGA3Y1OtoyVfCKKYOnBrGh9Pi/
 pqDQX5zqniJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxk/GQAKCRAbX0TJAJUV
 ViNxEACegKKjPqF9mFuiOOh1qxZY2hdWYxt9JORK53oeo2WF8ETaqVfVf/hksFQgIanXENzof2H
 STQHzhVrsCEoc/gkEU9VGkWiNVvkapj7HtvCxGJNk5EX+qBsZqaeqyZ/LX4p92SPxn8TJhrI8DS
 4dsnOxqS+0TuZtYkl8H/ceroPfEaewVZ5kpnYp/E+aX7qEoQjc8wOqy+eZpv5PMkVZcd5qdcL/G
 U7devOE/mYSByvcDXQJKvzn2iohr2tJJpzPqrZ5zRBJsP5iT58jr3LGIph0rnMgxhnjKHaFE17o
 AR+YEvvwGLHWe8car8ZQWHg2h/IyXvtWwl3ydc5hsIGmGmqV1qPC0flhHXo/ZcqlX9oSplZcJSg
 pKQD6Y/1bOavPTizMhFPPuL/ZcO36XqKFqd4Vyutu8ywj+8VNjzhfKs23EQSQpNKHNbzuzjRuJK
 iZoteSuOaH3n8VH1Yw87DDikEwN3fKzd4TVq0/mpUKAV83TENUy9sRqQSVY3noCjdqVJv9c89GC
 OIjOFshCkPjefzSDVnrAWJNM7nXZxX15ukHb6+UvgbjYAvK8jWaM0PWKrpKVwXDj2+77QVHiqxm
 emk6pOsojbaAD0m6pn2c/zw6WYI5VXoYL9zN7d1GYDrkQyI0nhEUNCAuiDVOlNwl4dIYCd/eJb7
 ajUQtJkkS6Qvj1w==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: qezcPZ3tjDlOHrfZaFwd5r5jGzyDR3Rq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXy0hEhu+2Fnyb
 /X2q9jsbrJaPeTiEFAyJ8LdtWR7OsaoCdA7G5yopMANRJZg0YljRcElH/3uU77yh6K3Ma6ssFf+
 D5hz5fTeVyltdGERytVoAGq+lEwofahQS9ZJ659VJzPLjaUGVZYuzcqiHolj9GoagTUsKyHJEVs
 uptGPUUawwu1d5I2eIjLUAJKiQFTr5jUQfrERiNlKOdnt4iHBLTWhcJ2yV1eg7pNWutuyIBE5oD
 U2Dh9VCfZITd5bs0po1wG+NOXd0ADM+HU8NUlCHv8oomDcc1KjAWDO0lvqAahRNZA6zXdemOU7V
 ePVr9zM1mOm1rSoAzG8kUpYL5zhVfprsdBateL+8Si6T16lFpoR1YpfglLIZQcX4KHwugqXAxXd
 YwXhX5nvkvTmrDZU4QhCM4QfTTI7a03sr2w4RmcNAJsIPX4H5AN26lYNlo2LyeV952lYJl9ojmh
 z/Sv+JL/1e1K1HBBdsQ==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b193f23 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=nijO8ig0EUWHUFNOrSIA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: qezcPZ3tjDlOHrfZaFwd5r5jGzyDR3Rq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXwp//R6OnbTau
 HBzH7BUabhd+z/rS5/F4WZ0A+XDVgeOYHzsvuab+wIvjqJxXB5Y9zMLsxoOflIXokMJBVv9cJn0
 90WPJ6qQKQujr3zx8U6Mn+q5CnN+jr8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090043

An orientation change reconfigures the whole QMPPHY: it powers off the
USB PHY, forces the common block down and back up, and reinitialises the
DP AUX. This also resets the DP PLL, which clocks a DP link that may
still be running.

That happens when a USB-C DP sink is unplugged and plugged back in the
other way around before the compositor has disabled the DP output: the
DP link and stream are still enabled, and the PHY gets reset underneath
them. On the Lenovo ThinkPad T14s Gen 7 (Glymur) the system then
resets, between 0.1 and 12 seconds later. The one capture that shows
what precedes the reset has TZ reporting a fatal error to the remote
processors right before it:

  qcom_q6v5_pas 32300000.remoteproc: fatal error received: sys_m_smsm.c:783:err fatal notification received from TZ
  qcom_q6v5_pas d00000.remoteproc: fatal error received: sys_m_smsm.c:512:TZ force stop

qmp_combo_typec_mux_set() already refuses to switch modes while the DP
PHY is powered on. Do the same for orientation changes, but remember the
new orientation and apply it once the DP PHY is powered off. Drop it if
the PHY got switched to USB4 in the meantime, as there is no orientation
handling in USB4 mode, and let a mode switch that reconfigures the PHY
before that take it along.

The DP controller also powers the PHY off and back on between link
training attempts, so the reconfiguration can happen there as well. That
is no different from an orientation or mode change arriving between the
two calls, which was already possible: the link clocks are off at that
point and qmp_combo_dp_power_on() programs the DP serdes, TX and PHY
registers from scratch.

While at it, take phy_mutex before looking at the PHY mode in
qmp_combo_typec_switch_set().

Fixes: 2851117f8f42 ("phy: qcom-qmp-combo: Introduce orientation switching")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 57 +++++++++++++++++++++++++++++--
 1 file changed, 55 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 8b4dbc4ff1dd..745d2c9810cf 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2653,6 +2653,9 @@ struct qmp_combo {
 	enum typec_orientation orientation;
 
 	struct typec_mux_dev *mux;
+
+	/* Requested while DP was powered on, applied when it is powered off */
+	enum typec_orientation pending_orientation;
 };
 
 static void qmp_v3_dp_aux_init(struct qmp_combo *qmp);
@@ -4313,6 +4316,8 @@ static int qmp_combo_dp_power_on(struct phy *phy)
 	return 0;
 }
 
+static int qmp_combo_reconfigure_phy(struct qmp_combo *qmp, enum qmpphy_mode new_mode);
+
 static int qmp_combo_dp_power_off(struct phy *phy)
 {
 	struct qmp_combo *qmp = phy_get_drvdata(phy);
@@ -4324,6 +4329,22 @@ static int qmp_combo_dp_power_off(struct phy *phy)
 
 	qmp->dp_powered_on = false;
 
+	/*
+	 * Apply an orientation change that came in while DP was running,
+	 * unless the PHY got switched to USB4 meanwhile, which has no
+	 * orientation handling and must not be reset under the USB4 router.
+	 */
+	if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE) {
+		if (!qmp->usb4_init_count) {
+			qmp->orientation = qmp->pending_orientation;
+
+			if (qmp->init_count)
+				qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode);
+		}
+
+		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
+	}
+
 	mutex_unlock(&qmp->phy_mutex);
 
 	return 0;
@@ -5082,16 +5103,38 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 {
 	struct qmp_combo *qmp = typec_switch_get_drvdata(sw);
 
+	guard(mutex)(&qmp->phy_mutex);
+
 	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
 		/* QMPPHY has no orientation handling in USB4 mode, don't cache the setting */
 		qmp->orientation = TYPEC_ORIENTATION_NONE;
+		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
 		return 0;
 	}
 
-	if (orientation == qmp->orientation || orientation == TYPEC_ORIENTATION_NONE)
+	if (orientation == TYPEC_ORIENTATION_NONE)
 		return 0;
 
-	guard(mutex)(&qmp->phy_mutex);
+	if (orientation == qmp->orientation) {
+		/* Flipped back before a deferred change got applied */
+		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
+		return 0;
+	}
+
+	/*
+	 * Reconfiguring the PHY for the new orientation resets the whole
+	 * QMPPHY, including the DP PLL that clocks a running DP link. Doing
+	 * that under an active DP link leaves the display hardware running
+	 * off a PHY that has been reset, which takes the system down. Defer
+	 * the change until the DP PHY is powered off.
+	 */
+	if (qmp->dp_powered_on) {
+		dev_dbg(qmp->dev, "typec_switch_set: DP PHY is in use, deferring orientation %d\n",
+			orientation);
+		qmp->pending_orientation = orientation;
+		return 0;
+	}
+
 	qmp->orientation = orientation;
 
 	/*
@@ -5172,6 +5215,15 @@ static int qmp_combo_typec_mux_set(struct typec_mux_dev *mux, struct typec_mux_s
 		return 0;
 	}
 
+	/*
+	 * The PHY gets reconfigured right away, so take along an orientation
+	 * change that is still waiting for the DP PHY to be powered off.
+	 */
+	if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE) {
+		qmp->orientation = qmp->pending_orientation;
+		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
+	}
+
 	/* The mux still receives Type-C events, even if all PHYs are uninitialized */
 	if (!qmp->init_count)
 		return 0;
@@ -5518,6 +5570,7 @@ static int qmp_combo_probe(struct platform_device *pdev)
 	dev_set_drvdata(dev, qmp);
 
 	qmp->orientation = TYPEC_ORIENTATION_NORMAL;
+	qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
 
 	qmp->cfg = of_device_get_match_data(dev);
 	if (!qmp->cfg)

-- 
2.54.0


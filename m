Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773933;
	b=m8O4h6xv228tpPD+a2NQrGMlZuqx4WeJhELAW/mWtqVCdL1YjBiRA6dFrABjzIv/5XzI
	 eKWmXueSm9TpY8bUqKIDQbGjipPpc91VwoQSf20RaG8ZI/a+p7ofIaAhSk4Q8jkLx+qDh
	 amceOq5h40g2SSbNJk09g2KJ9uC7N1cy2OOauuCqZVGvTpjo/fXVL4PWNGxpKcEdaJ2KU
	 +PwkRV4H9f6OzAUDjSRglfk7BLj1F1zu/Tj1Yzwk9YTpBw/g9PVx/JbubOxLgaMIpBoRj
	 JWb9lDpMMLt1RqOCy5HFcQTTD4XZkNG008MDc51vlG+IIA9RTlBTuFCvutRTIeFOmgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773933;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+JfAezPwb/baBz9g9aHfhDhBlKmImRM35x0k9Vf9y0Q=;
	b=z3/G9u3yvhfj2dOPqe8CQlFQu2vLKoaqUNqC0v+qVm9iNh7kfSG0x1fl2GkKITIWi3Uu
	 hUjZgFJV4H3+AYUGNfQEdMq2y0b4QEEpbtgnN0WQpFEmcVidSgngHdHFq9IIpejsbTHtj
	 /bOSmFZija/qPFtZvRBFHZVDlJpH/5Y0KqKco+3elchhc2Ea8rT0PPFZAwxANivL6842V
	 Y5f6zNN/uXgpZN9Nt/MVQSNjgQZ49oHjVEi5wt0iBOT+WMVmQ7hZTIQgXQNwIz5KHXRMI
	 UGUbaA52Vf0jMtUm0fqwPMr6xBUoUosrW/vjjmHFBvtYSLtRbmPR7LtiRsXhgEwc8Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7reppZD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4GsSKO9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CB7606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41CB7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7reppZD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4GsSKO9
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9qlTU4183191
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+JfAezPwb/baBz9g9aHfhDhBlKmImRM35x0k9Vf9y0Q=; b=c7reppZDKRcrxxnJ
	Zk2PcU71pctXieOBYcT76+IrHhQKJGRfxLTER8zLWaEDpULaN9E9WYVqSRS3/DR7
	hGKGIaWiXGp4GShuqlGqQ3CMN0wv/KUP7rE3PcR0Az29D2Za7qM5qUINrDlfp3dR
	ROVLU6hDaYKKoE0r8OGk4pRSLKJDHaFdGE039qDyU5cIsQ5hqw+OojFjODITnUMQ
	hSc43gL5gfP+NNgFVJd/hsbCI1cVrvSpGD1M0GsAA/lA3rXJBparyCxT+yJ9Rjhv
	MsdB15UkRhI74ssnJQBIR/z4wYjq7JUt5ww+KQAaCnDq65WQEYaRcm6Gy4Qr4aEz
	HtClqA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6k9f6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:52 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso2896888b3a.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 05:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773931; x=1798378731; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+JfAezPwb/baBz9g9aHfhDhBlKmImRM35x0k9Vf9y0Q=;
        b=i4GsSKO9lQq0QP45y+WvvCWWnJ132+CBzcmXYXDSZOa8Hl8H9aQ1J+/BTip8A/wFum
         ph6cvuwO3B+94iPSAScaXsz9sbFHN18edMgd3iI7HP8i8AI3h+4uQWJo9yCkzxZv9oXB
         qHOMdweGsw+A0NPNh2iKWnGvWSE79HNV/DHcQgGpzpjnMO0rYm1mDg2Me5vIi7hMKtoO
         xvxmj+08Yw1/+Ae3CD3Vdja5aUHu1IDHIMRABqBnYiprWo5bs4fDq4HoWpCZshgScVco
         Mz9tknSPJrwQjj88Mbe6ogNPnXcmEhihman+1E8f+q0ZcoIEeTWBwIOs9OmZvdV2+xVy
         nPIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773931; x=1798378731;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+JfAezPwb/baBz9g9aHfhDhBlKmImRM35x0k9Vf9y0Q=;
        b=I3hS3AxeyPc2Q4tncfsGCxpx5DotDidmBHZEetr3cfwtCY10h3RL8ch5FL8qvGqIUT
         YdJLDpIiZAaYfHC+aTWbbPCbOfWkAHMusrU0VbJY3YeUhu5vcRaZ3eq4QDvj8hcejdHs
         DZeK3fSDKbAhOHQyBrL3fmdbXCUN22NsuxouPJA0yUSdQJAOXJo9YVUD6Eqz7CNAwi4t
         NqCJ27SfMSYWD4Ob44AiGsNDwpM9adprDBdtXSiWN7OzAwnuPF7UYHBDttt92HmdpBGq
         LONiePGtFX3CKPTC9MqNEzGVp/TRRe9YIgWnQBYUW1GX+z2pszhH/3YUqrlWUQe/e+i4
         aT3w==
X-Forwarded-Encrypted: i=1; AL+hErE2zfU2SyrlI+lx0jTqjb6QP3aaOpkjFk4yVedh6ArGtoAp7eNrLk8f0BFsqsLddR1Kv4m6W8xnMvrLqOVZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHLe+fyEHJ5PMEWr/PHxUTFFbtCXBDDOOR7hVXo5+i/IiJ9fXlm
	WN5y6LG2qQFDa0G4o0Oh4Mydede4tdFSUA3+W5O3wZzFxQ4SfU1WILCWdI3gJ8z3jTIzbjyH4Yr
	014iSaHOlFBcNZbXpa0BnYiFlQCzNxK2G4LUACo7Jj894XmNEYH5rLGZW8sJ84l73Fxmr
X-Gm-Gg: AZFdTZerZFBT47+oV4Nepc2nzmR9aBzH37m/NBLrPGU+8/oeOj3yIQ1aH+ln73BeL4l
	p1uztWi+YBU3da6mPungEuFiSwt/FTN/Fmnrr00mApju5/z7U7HKelPDutA2ZZ1NohGqlKmYFxc
	a9O+L99As03hKWXHdPM78GAYsV8NCLNU705zwnyvxD4Xo0yN56rm00KYhLLwZWKql2a1xocI6YK
	N7pJpHDSzHKlm4u7Ssd6agakXuqAnv8VE4rGI53MjdF8Z1lZFZvrUiTQjNCZyoy3U4Q4JI9gvY2
	47QCOWQkHRe/X/8U/4QM/5adiEQRFXh2ehHnnbV8IEol21r2empksh/imrpEFzpHJtZMIVmvh5C
	CJswyR2BfxkyWVuKhsqaaAamOS6mK9gBxHah9NqEpAQ4VBpEk3bKHEga3t6IaqEhPEsjPLvxW3A
	1RuBcw3QmjiBB6y9VsFGgG
X-Received: by 2002:a17:90b:5805:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b9b4058d63mr2758425a91.29.1797773930829;
        Sun, 20 Dec 2026 05:38:50 -0800 (PST)
X-Received: by 2002:a17:90b:5805:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b9b4058d63mr2758413a91.29.1797773930304;
        Sun, 20 Dec 2026 05:38:50 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:38:49 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:16 +0530
Subject: [PATCH v2 05/15] drm/msm/dp: program the DSC PPS and data transfer
 offset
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-5-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=11916;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=6ifKUssOk4488rKnKuS/mU8Z6Pu/RCVzRtMQmWoi0wA=;
 b=dfr2GRLI0uEfbcvmznLvlRYVhj7FWRfmFz8YY0J/HoZW9ttrqFVIYhRcrnRyYAAoIG4MAdD23
 WEdqnbesiw7B5zQzio+xkwCNWs7iWCIeMjntgedymVpvps0lpGIKY8u
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXwzU2QnhKoSzn
 r9IM/tg88lonA5Zfj8UGrcNE6EnaYKn4x4qUuxYiB7g4IFlBYgNrppN+EyB4naT/ieAmmjPwqRJ
 yYOM2sRuf+oDXgLmI5nTGOecvjaIKjBNPiaAQ0sMqn5bytXqHcFBuXnUB7ETkxelm6quRa3bpa9
 C2MhAu2UYmpmVQNqhpB9rt2/ythPg83Ko+JO85FQJ/E5BdBIdRZlboJMe1XxLyEtQDJzeWfthOD
 AcDF/yJ7jJ85L92xqUIU0kqdvJWeYtfensQ2qltuDplP+VxyDMGHGsIQEbPaixC8V960mE4X3u4
 kE5c+2TVW8o4aCYtJ87iahfcHq3wQeXFv5pSA1PpioeX0i/rJKmpzz1zqi5ubJ7LwBC3KKywnld
 1upCMGF7Z/r8t0gWKVgBkCiyKAj5Pgc6r2FcL02OEsHWuxtFuv8UHIl0sbHZUGyyR12Ky4qhtoa
 5MCAe2p+6WIh/69Nlqw==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b27da6c cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hFOM_8lWpOLbg10dqvwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: lALchTPbFE8lo1pOigHo6jgcEgg8oDEi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX7vvxSoYRGAxX
 TVsPqKRZeL1698bLsoCCY5Nw+Ow5VtEkK0Bogda/Q5DzTqDAQ5kuDUtv6mwwJvd1sZHK4IyCbyk
 SMtILddyT9VVRLc8WzlLzzwI5p5dQsY=
X-Proofpoint-ORIG-GUID: lALchTPbFE8lo1pOigHo6jgcEgg8oDEi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

DSC requires the DP controller to send a picture parameter set and pace
the compressed stream with the DSC data transfer offset.

Add helpers to pack and program the DSC PPS, configure the DSC DTO and
compression control registers from the checked display mode, and clear
the DTO/compression state when DSC is disabled. Route the DSC register
accesses through the selected stream register bank so the same helper can
be used for SST and MST streams.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 135 +++++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/msm/dp/dp_panel.h |   2 +-
 drivers/gpu/drm/msm/dp/dp_reg.h   |  23 +++++++
 drivers/gpu/drm/msm/dp/dp_utils.c |  28 ++++----
 drivers/gpu/drm/msm/dp/dp_utils.h |   1 +
 5 files changed, 174 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 883521229e76..56ceb09077f9 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -8,15 +8,25 @@
 #include "dp_utils.h"
 
 #include <drm/drm_connector.h>
+#include <drm/display/drm_dsc_helper.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_of.h>
 #include <drm/drm_print.h>
 
 #include <linux/io.h>
 #include <linux/types.h>
-#include <asm/byteorder.h>
+#include <linux/unaligned.h>
 
 #define DP_INTF_CONFIG_DATABUS_WIDEN     BIT(4)
+#define DP_COMPRESSION_EOL_BYTE_ALIGNMENT	3
+#define DP_PPS_REGISTER_BYTES			4
+#define DP_DSC_PPS_PAYLOAD_BYTES		88
+#define DP_DSC_PPS_PAYLOAD_REGS			(DP_DSC_PPS_PAYLOAD_BYTES / \
+						 DP_PPS_REGISTER_BYTES)
+#define DP_DSC_PPS_PARITY_BYTES			(((DP_DSC_PPS_PAYLOAD_REGS + \
+						   DP_PPS_REGISTER_BYTES - 1) / \
+						  DP_PPS_REGISTER_BYTES) * \
+						 DP_PPS_REGISTER_BYTES)
 
 struct msm_dp_panel_private {
 	struct device *dev;
@@ -37,8 +47,14 @@ u32 msm_dp_stream_reg(enum msm_dp_stream_id id, u32 reg)
 
 	if (id == DP_STREAM_0)
 		return reg;
+	if (is_s1 && reg >= REG_DP_COMPRESSION_MODE_CTRL &&
+	    reg < DP_PPS_PPS_0_3 + DP_DSC_PPS_PAYLOAD_BYTES)
+		return reg + REG_DP1_COMPRESSION_MODE_CTRL -
+			REG_DP_COMPRESSION_MODE_CTRL;
 
 	switch (reg) {
+	case MMSS_DP_FLUSH:
+		return is_s1 ? MMSS_DP1_FLUSH : reg;
 	case REG_DP_STATE_CTRL:
 		return is_s1 ? REG_DP_STATE_CTRL : REG_DP_MSTLINK_STATE_CTRL;
 	case REG_DP_CONFIGURATION_CTRL:
@@ -552,12 +568,125 @@ void msm_dp_panel_tpg_config(struct msm_dp_panel *msm_dp_panel, bool enable)
 	msm_dp_panel_tpg_enable(msm_dp_panel, &panel->msm_dp_panel.msm_dp_mode.drm_mode);
 }
 
-void msm_dp_panel_clear_dsc_dto(struct msm_dp_panel *msm_dp_panel)
+static void msm_dp_panel_write_dsc_pps(struct msm_dp_panel_private *panel,
+				       const struct msm_dp_display_mode *mode)
+{
+	struct drm_dsc_picture_parameter_set pps;
+	struct dp_sdp_header header;
+	u8 header_parity[DP_PPS_REGISTER_BYTES];
+	u8 parity[DP_DSC_PPS_PARITY_BYTES] = {};
+	unsigned int i;
+
+	drm_dsc_pps_payload_pack(&pps, &mode->dsc);
+	/* RGB uses PPS bytes 0..87; native 4:2:0/4:2:2 is not supported here. */
+	drm_dsc_dp_pps_header_init(&header);
+	for (i = 0; i < ARRAY_SIZE(header_parity); i++)
+		header_parity[i] = msm_dp_utils_calculate_parity(((u8 *)&header)[i]);
+	msm_dp_write_link(panel, DP_PPS_HB_0_3, get_unaligned_le32(&header));
+	msm_dp_write_link(panel, DP_PPS_PB_0_3, get_unaligned_le32(header_parity));
+	for (i = 0; i < DP_DSC_PPS_PAYLOAD_REGS; i++) {
+		u32 word = get_unaligned_le32((u8 *)&pps + i * DP_PPS_REGISTER_BYTES);
+
+		parity[i] = msm_dp_utils_calculate_parity32(word);
+		msm_dp_write_link(panel, DP_PPS_PPS_0_3 + i * DP_PPS_REGISTER_BYTES,
+				  word);
+	}
+	for (i = 0; i < ARRAY_SIZE(parity) / DP_PPS_REGISTER_BYTES; i++)
+		msm_dp_write_link(panel,
+				  DP_PPS_PB_4_7 + i * DP_PPS_REGISTER_BYTES,
+				  get_unaligned_le32(parity +
+						     i * DP_PPS_REGISTER_BYTES));
+}
+
+static bool msm_dp_panel_build_dsc_config(const struct msm_dp_display_mode *mode, bool mst,
+					  u32 *dto, u32 *compression)
+{
+	static const u8 mst_be_in_lane[] = { 8, 1, 1, 1, 2, 2, 2, 4, 4, 4, 8, 8 };
+	u32 eol_bytes, slice_count;
+	u8 be_in_lane;
+
+	switch (mode->dsc.slice_count) {
+	case 1:
+		slice_count = DP_COMPRESSION_SLICES_PER_LINE_1;
+		break;
+	case 2:
+		slice_count = DP_COMPRESSION_SLICES_PER_LINE_2;
+		break;
+	case 4:
+		slice_count = DP_COMPRESSION_SLICES_PER_LINE_4;
+		break;
+	default:
+		WARN_ON_ONCE(1);
+		return false;
+	}
+
+	eol_bytes = roundup(mode->dsc_bytes_per_line,
+			    DP_COMPRESSION_EOL_BYTE_ALIGNMENT) -
+		    mode->dsc_bytes_per_line;
+	if (WARN_ON_ONCE(!FIELD_FIT(DP_DSC_DTO_NUMERATOR, mode->dsc_dto_n) ||
+			 !FIELD_FIT(DP_DSC_DTO_DENOMINATOR, mode->dsc_dto_d) ||
+			 !FIELD_FIT(DP_COMPRESSION_BYTE_COUNT,
+				    mode->dsc.slice_chunk_size) ||
+			 !FIELD_FIT(DP_COMPRESSION_EOL_BYTES, eol_bytes)))
+		return false;
+
+	/* MST byte-enable rotates over a 12-byte VC payload group. */
+	be_in_lane = mst ? mst_be_in_lane[mode->dsc_bytes_per_line % 12] :
+		DP_COMPRESSION_BE_IN_LANE_SST;
+
+	*dto = DP_DSC_DTO_EN | DP_DSC_DTO_EN_WO_READY_FOR_VIDEO |
+		FIELD_PREP(DP_DSC_DTO_NUMERATOR, mode->dsc_dto_n) |
+		FIELD_PREP(DP_DSC_DTO_DENOMINATOR, mode->dsc_dto_d);
+	*compression = DP_COMPRESSION_EN |
+		FIELD_PREP(DP_COMPRESSION_SLICES_PER_LINE, slice_count) |
+		FIELD_PREP(DP_COMPRESSION_BYTE_COUNT,
+			   mode->dsc.slice_chunk_size) |
+		FIELD_PREP(DP_COMPRESSION_EOL_BYTES, eol_bytes) |
+		FIELD_PREP(DP_COMPRESSION_BE_IN_LANE, be_in_lane);
+
+	return true;
+}
+
+static void msm_dp_panel_disable_dsc(struct msm_dp_panel_private *panel)
+{
+	u32 flush = msm_dp_read_link(panel, MMSS_DP_FLUSH);
+
+	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO, 0);
+	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO_COUNT, 0);
+	msm_dp_write_link(panel, REG_DP_COMPRESSION_MODE_CTRL, 0);
+	msm_dp_write_link(panel, MMSS_DP_FLUSH, flush & ~DP_FLUSH_PPS);
+}
+
+void msm_dp_panel_config_dsc(struct msm_dp_panel *msm_dp_panel, bool enable, bool mst)
 {
 	struct msm_dp_panel_private *panel =
 		container_of(msm_dp_panel, struct msm_dp_panel_private, msm_dp_panel);
+	const struct msm_dp_display_mode *mode = &msm_dp_panel->msm_dp_mode;
+	u32 compression, dto, flush;
+
+	if (!enable) {
+		msm_dp_panel_disable_dsc(panel);
+		return;
+	}
+	if (WARN_ON_ONCE(msm_dp_panel->stream_id > DP_STREAM_1))
+		return;
+
+	if (WARN_ON_ONCE(!mode->dsc_enabled || !mode->dsc_pclk_per_line ||
+			 !mode->dsc.slice_count || !mode->dsc_dto_n ||
+			 !mode->dsc_dto_d) ||
+	    !msm_dp_panel_build_dsc_config(mode, mst, &dto, &compression))
+		return;
+
+	flush = msm_dp_read_link(panel, MMSS_DP_FLUSH);
+	msm_dp_panel_write_dsc_pps(panel, mode);
+
+	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO_COUNT, mode->dsc_pclk_per_line - 1);
+	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO, dto);
+	msm_dp_write_link(panel, REG_DP_COMPRESSION_MODE_CTRL, compression);
 
-	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO, 0x0);
+	/* Repeat PPS each frame so a reconnected sink can recover. */
+	msm_dp_write_link(panel, MMSS_DP_FLUSH,
+			  (flush & ~DP_FLUSH_LAST_PPS) | DP_FLUSH_PPS);
 }
 
 static void msm_dp_panel_send_vsc_sdp(struct msm_dp_panel_private *panel, struct dp_sdp *vsc_sdp)
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index f26e989ced3a..b397fc26af80 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -84,7 +84,7 @@ void msm_dp_panel_handle_sink_request(struct msm_dp_panel *msm_dp_panel,
 				      const struct drm_edid *drm_edid);
 void msm_dp_panel_tpg_config(struct msm_dp_panel *msm_dp_panel, bool enable);
 
-void msm_dp_panel_clear_dsc_dto(struct msm_dp_panel *msm_dp_panel);
+void msm_dp_panel_config_dsc(struct msm_dp_panel *msm_dp_panel, bool enable, bool mst);
 
 void msm_dp_panel_enable_vsc_sdp(struct msm_dp_panel *msm_dp_panel, struct dp_sdp *vsc_sdp);
 void msm_dp_panel_disable_vsc_sdp(struct msm_dp_panel *msm_dp_panel);
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index a82261c7a19b..2e3403bb0d5d 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -242,6 +242,20 @@
 #define MMSS_DP_PSR_CRC_B			(0x00000158)
 
 #define REG_DP_COMPRESSION_MODE_CTRL		(0x00000180)
+#define DP_COMPRESSION_EN			BIT(0)
+#define DP_COMPRESSION_EOL_BYTES			GENMASK(4, 3)
+#define DP_COMPRESSION_SLICES_PER_LINE		GENMASK(6, 5)
+#define DP_COMPRESSION_SLICES_PER_LINE_1		0
+#define DP_COMPRESSION_SLICES_PER_LINE_2		1
+#define DP_COMPRESSION_SLICES_PER_LINE_4		3
+#define DP_COMPRESSION_BE_IN_LANE			GENMASK(13, 10)
+#define DP_COMPRESSION_BE_IN_LANE_SST		10
+#define DP_COMPRESSION_BYTE_COUNT			GENMASK(31, 16)
+#define DP_PPS_HB_0_3				(0x00000184)
+#define DP_PPS_PB_0_3				(0x00000188)
+#define DP_PPS_PB_4_7				(0x0000018c)
+#define DP_PPS_PPS_0_3				(0x000001a8)
+#define REG_DP1_COMPRESSION_MODE_CTRL		(0x00000560)
 
 #define MMSS_DP_AUDIO_CFG			(0x00000200)
 #define MMSS_DP_AUDIO_STATUS			(0x00000204)
@@ -320,6 +334,10 @@
 #define MMSS_DP_VSCEXT_7			(0x000002EC)
 #define MMSS_DP_VSCEXT_8			(0x000002F0)
 #define MMSS_DP_VSCEXT_9			(0x000002F4)
+#define MMSS_DP_FLUSH				(0x000002f8)
+#define MMSS_DP1_FLUSH				(0x000002fc)
+#define DP_FLUSH_PPS				BIT(0)
+#define DP_FLUSH_LAST_PPS				BIT(2)
 
 /* Stream 1 (DP1) registers, relative to link_base. */
 #define REG_DP1_CONFIGURATION_CTRL		(0x00000400)
@@ -377,6 +395,11 @@
 
 #define MMSS_DP_TPG_MAIN_CONTROL		(0x00000060)
 #define MMSS_DP_DSC_DTO				(0x0000007C)
+#define DP_DSC_DTO_EN				BIT(0)
+#define DP_DSC_DTO_EN_WO_READY_FOR_VIDEO		BIT(3)
+#define DP_DSC_DTO_NUMERATOR			GENMASK(14, 8)
+#define DP_DSC_DTO_DENOMINATOR			GENMASK(22, 16)
+#define MMSS_DP_DSC_DTO_COUNT			(0x00000084)
 #define DP_TPG_CHECKERED_RECT_PATTERN		(0x00000100)
 
 #define MMSS_DP_TPG_VIDEO_CONFIG		(0x00000064)
diff --git a/drivers/gpu/drm/msm/dp/dp_utils.c b/drivers/gpu/drm/msm/dp/dp_utils.c
index 4a5ebb0c33b8..e1ceb02d4edf 100644
--- a/drivers/gpu/drm/msm/dp/dp_utils.c
+++ b/drivers/gpu/drm/msm/dp/dp_utils.c
@@ -51,27 +51,33 @@ u8 msm_dp_utils_get_g1_value(u8 data)
 	return ret_data;
 }
 
-u8 msm_dp_utils_calculate_parity(u32 data)
+static u8 msm_dp_utils_calculate_parity_nibbles(u32 data, u8 nibbles)
 {
 	u8 x0 = 0;
 	u8 x1 = 0;
 	u8 ci = 0;
-	u8 iData = 0;
-	u8 i = 0;
-	u8 parity_byte;
-	u8 num_byte = (data & 0xFF00) > 0 ? 8 : 2;
-
-	for (i = 0; i < num_byte; i++) {
-		iData = (data >> i * 4) & 0xF;
+	u8 data_nibble;
+	u8 i;
 
-		ci = iData ^ x1;
+	for (i = 0; i < nibbles; i++) {
+		data_nibble = (data >> i * 4) & 0xf;
+		ci = data_nibble ^ x1;
 		x1 = x0 ^ msm_dp_utils_get_g1_value(ci);
 		x0 = msm_dp_utils_get_g0_value(ci);
 	}
 
-	parity_byte = x1 | (x0 << 4);
+	return x1 | (x0 << 4);
+}
 
-	return parity_byte;
+u8 msm_dp_utils_calculate_parity(u32 data)
+{
+	return msm_dp_utils_calculate_parity_nibbles(data, (data & 0xff00) ? 8 : 2);
+}
+
+u8 msm_dp_utils_calculate_parity32(u32 data)
+{
+	/* PPS payload words always contain four bytes, including zero bytes. */
+	return msm_dp_utils_calculate_parity_nibbles(data, 8);
 }
 
 void msm_dp_utils_pack_sdp_header(struct dp_sdp_header *sdp_header, u32 header_buff[2])
diff --git a/drivers/gpu/drm/msm/dp/dp_utils.h b/drivers/gpu/drm/msm/dp/dp_utils.h
index 2e4f98a863c4..0ae71a5fd45a 100644
--- a/drivers/gpu/drm/msm/dp/dp_utils.h
+++ b/drivers/gpu/drm/msm/dp/dp_utils.h
@@ -31,6 +31,7 @@
 u8 msm_dp_utils_get_g0_value(u8 data);
 u8 msm_dp_utils_get_g1_value(u8 data);
 u8 msm_dp_utils_calculate_parity(u32 data);
+u8 msm_dp_utils_calculate_parity32(u32 data);
 void msm_dp_utils_pack_sdp_header(struct dp_sdp_header *sdp_header, u32 header_buff[2]);
 
 #endif /* _DP_UTILS_H_ */

-- 
2.34.1


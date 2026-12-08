Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728024;
	b=k7XVeL8s9pPA2vYuSG7KgZVwNbDN59bCmG7kCTtcY4qhwL1BdGQOSgAbtHOFLHR8bxa8
	 vWocAc14P51Pd9Uahp0x+Dinr1qaGsYWBC1QdyA8xgAbKSmpfAvr8NF9gHUNceICCixJw
	 5XHzYRCtyfsy7kfSeklMXdUAqnGvd/fNpNbryjXpN0ZyGud94i2YOf36S6puSRPHptPfU
	 pouj3l9GsY+bGgn06ke0xz+uoXfNJv7TZGCg2DmwEwD2SsUJ6fhUMNtVfoVmquRnkcGXs
	 y/RC/QMUTtcoMbGdOguwuOZej1e70ex3NV7lrxv+YIbptNl9mpIRJfCYy5z2jfK/KSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728024;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9vTQer4uWDpwTHhiUly5jEPLnVJYFL2JTXvhJv2XkLM=;
	b=XiHDlmYZWD9h9nxa8+RyZDFqAVQ6aS+sYD0i672vux+dr0cVmrV+BiMbPyV2TLQTt/qt
	 wtbGpOD6y0X43SfZGshK5kMClRApGMJDscyYKAblDhfYd+37Eq6/q0/vEpCSwoLD57WsZ
	 A7BPog3K87ReM3QiQAcGfQlAYZ+iK31BY/m2yL+79IpuBiDx6EyaeoRHSCzBQ8rRvJIUT
	 Cn6S7YW0ZQ6uT/BCRvn53w88M8bjRrWwvSmetyHUI7ZcYkaAxNzh9mq2apBKgVj/7xcxo
	 9WYqKNrVQbHOfzxO46t3P/OTx4g+oXEfMzsVwDpeKmNPtZC+tjN8XMlYCyUPJ6k2mkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TmpmIMeG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKGJD4Xv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4127C606A335
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4127C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TmpmIMeG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKGJD4Xv
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G2uH226144
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:07:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9vTQer4uWDpwTHhiUly5jEPLnVJYFL2JTXvhJv2XkLM=; b=TmpmIMeGQj+ZBHpv
	as7iLaKF+dV3bmFA2d8flC77XEBsbunBM3xUonNGjsFbgwle2dbdAdKH4oiLxUq5
	FJZmR48XVz4q5WMLYLbZmnPIDDITRfSDzzEHgapoixXi3d7mUocGsEeruwbqrSkf
	A4PQIdZA+zoEB3I5csS/6a/KsAE16JPnhT9R0Qy93T7dFUQGR5zY5fOc0TYVnIuQ
	JPrA+rN0gNpnSbjsq81/pWpeKBE3fCvjojIcrOWQOz+LonBTRODG5XENwfcSkInf
	0O9DEvnUiSOdWvxaj0bIIfpY8mG7OlKeEO+/mY3mGfXiccvc4EWSMUBVCdpX1FyJ
	jxuB3Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygjwe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:07:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a37bdbae0so639332285a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:07:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728023; x=1797332823; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9vTQer4uWDpwTHhiUly5jEPLnVJYFL2JTXvhJv2XkLM=;
        b=EKGJD4XvxhMFsFrNXJXBDIo0z02fTuaHlXtGPO8f1lRJBLIWj226l7IvIQWLDjrRa2
         oLUAiNxZhB/BBF+gtH7nmXvoMcrIgl9mfrbsAzgL4qeCxreQOTClqYapnAz7bVjB14Xq
         h70mnMAph1UcUBUGnAhc7Rv/axRHsaSAfQ8ZRMMgV73I5h4HljHDw1+aBj5QvfILehQr
         pPvHgZOtd2YXbR4+WbNLufRgJ7nJnSK0C6XUT3LXz6LxnO5wWbUMSu+/IZJUVBlNGFjW
         BLv6T2uGBtx6cvO4Qv1KNHBXSPv3VTPzLoWFvmCGrz383ZVB4fHmBozxqH1fUL5f8Tys
         nH4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728023; x=1797332823;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9vTQer4uWDpwTHhiUly5jEPLnVJYFL2JTXvhJv2XkLM=;
        b=CKR0DZ2bVRxmXmutW6DF3U2zkye8R9j9rfauugjv2nBYFQfv5+XIREtF1tEdRJTTbm
         sp0fqUWlshVY/8zpI9Ksh3EYqJZYtiiRLDuJPTYIw2gYEr6iHExgduFyuLr3iHTyb9fG
         TwqQL53GOCmBSdulRVnh8ixS2a8NZJ0MqLnEuyPzUa9TlAJ6COvAWnz15rf4BJC7omjM
         02waAIngH1A8Fl72ha/3Q54sHeRxWvYBIkRVHNbHYHxRs0cNpn5xdHiGcX7G7VmXC/o6
         VXJ7vzfNQ8jKB7dhK3sq7q+jRrYVFj8puywn2V+3M4XYKTZ+KdA6kjJV9nfohNDv84SW
         9rLA==
X-Gm-Message-State: APuU4Z80rHUTxjH9Xxy2Yd8kA8BW1HIpwXNvnL7RBS67wGCCvLtMjBQA
	cTSIGCecFbdcZVVZ/6AmD5dmPFNEZyjlPpqlr0qvR5V2U7SSdEhDg2EiPcseKpnjt/K74S722Ie
	qtGHZn5M23043WgGlTZkDXZvSToMKT0A8ns2G+eD/ZebSLY8mtHt8+XtElFVw5y/guHKI
X-Gm-Gg: AZFdTZeYWjKQw7Hf05wcA9fQov1Rg9gy0LBfZvfulh0PTPpBf9Br4k9cdPKQ3VvIcbs
	0Zdb7nvzKGIGz6FYcRYWYAVALEi2BVgR+z2A648lh79aAQmMlw56EeezJyGZldUW+NNzs+NCHdv
	jcyg8lX683BKCtveFTG4mZ8VHyZlPp0nJ2jUFLjJoMBXliJ0/loPkg6W6aFETNuocCYthvfb3q/
	JPR8C9YNrnlj7h6WmLAtO2himvfAttijt64XRW5QqAtS/FbeycAzoQes8Qds8TJsKyhd+gIWJRv
	zI+GVJEZkzeaDUntpjruhkBKLnu0Dm8JU/ZmJNBHPlOAoLMOB2jP9MbRPKhS8c91FsaoTEKRlBq
	o2ZYgySSrnnXfUSXd0pkMS8t6N0jgyoqDjRUp/XlPdhern2ZMSDY2VhTE0XK18nMcblNuW/Fmhw
	AHf47kTqWu9xph29F1yra+/rpyqIaQI+ghb2dy
X-Received: by 2002:a05:620a:448a:b0:949:5dea:16b0 with SMTP id af79cd13be357-94a82f56ebamr1958044985a.81.1796728022505;
        Tue, 08 Dec 2026 03:07:02 -0800 (PST)
X-Received: by 2002:a05:620a:448a:b0:949:5dea:16b0 with SMTP id af79cd13be357-94a82f56ebamr1958034185a.81.1796728021063;
        Tue, 08 Dec 2026 03:07:01 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:00 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:39 +0800
Subject: [PATCH v10 15/31] drm/msm/dpu: use stream_id to select MST
 interfaces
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
Message-Id: <20261208-msm-dp-mst-v10-15-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2620;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=Y43hR8p32aTVge681JEbVOXrZXVDHDQymb1faoffrnM=;
 b=TDxc1etHbJuoRAvh827LECtZsOMbD2QZHZ27/IyK5lFUXH2aMQikSSMp4dRcCfGs3BkIY2iC1
 HX34+ZajIwmADDCxCLYSC5R3QLhCvGFRqvM7Ve4lKO+KSkD8ZOfLAPd
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX88lHZ+IURx6b
 79wWBzAz2pzHgurPyCCNolKtpw2MfdcrvOtyyehRDXklNa6Iyf9ILrjm7smeZ2gVFzgUL8gGtZh
 5VEa7gZNrjjvZ6AgdyxoxJxylD971MZsbmhNfzzbOXufnwS9BNE01JadbEdMMIyNCfhdGZJVaWi
 2KIZx7qn5AMcwpZtWXom3DsgLpENqm1g6tiQQ5Xtw90ND8D2ABjdCs2VNw00LMmWdlD0KXE4l8D
 oZnIFhkvpo8kXqgi5taWdGcSUuPh9WFONr9JwTmZivOc6UG41ymJqd1SpLhf3BNiZwL11RtNPiu
 ZCC4JKIQAa6yoUs07FZzNWkEJjtveBPlS1t+h7iQ8vU1lnkUDxyEchOFU9c/O4+vbVpzHItw43B
 /wZDpKa+iecv/gqJ308cFV1iTBi3Wm1NOfvDAOS58ESJ9WfBm5U3+R6MKY4qBnV3aPQM7rOFWVU
 SybvWnIc7yp4ZHwihgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+189ArBsdQBA
 hAgn+/Ditemn6NVhJdspcjVVMmm0wNSVNFPPCo53JOUqvA9/UjBawhWGbzNpJt6WUrHjG6CL1ZI
 +3lHt1w4NiZmn9iZc7Gs9gSifZ7Ps+g=
X-Proofpoint-GUID: lMtaiuGGUTCM17E0RLKTtWTYxYc4ncY6
X-Proofpoint-ORIG-GUID: lMtaiuGGUTCM17E0RLKTtWTYxYc4ncY6
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e4d7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=m4XVQ0OAQ8bppu2UB-MA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

For MST, multiple streams can share the same DP controller, making
(controller_id, intf_type) insufficient to uniquely identify a DPU
interface.

Add stream_id to msm_display_info and use it to select the matching
interface for a stream.

For DSI, eDP and SST configurations, stream_id remains zero and
behavior is unchanged.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 7 ++++---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h | 4 +++-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 5e1c98371181d..a8dcc8c684eb2 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -1437,17 +1437,18 @@ static struct dpu_hw_intf *dpu_encoder_get_intf(const struct dpu_mdss_cfg *catal
 		struct dpu_rm *dpu_rm,
 		struct msm_display_info *disp_info, int index)
 {
-	int i = 0;
+	int i = 0, cnt = 0;
 	u32 controller_id = disp_info->h_tile_instance[index];
+	int stream_id = disp_info->stream_id;
 
 	if (disp_info->intf_type == INTF_WB)
 		return NULL;
 
 	for (i = 0; i < catalog->intf_count; i++) {
 		if (catalog->intf[i].type == disp_info->intf_type
-		    && catalog->intf[i].controller_id == controller_id) {
+		    && catalog->intf[i].controller_id == controller_id
+		    && cnt++ == stream_id)
 			return dpu_rm_get_intf(dpu_rm, catalog->intf[i].id);
-		}
 	}
 
 	return NULL;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
index 4942097e76137..d277c162c1618 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
@@ -27,7 +27,8 @@
  * @num_of_h_tiles:     Number of horizontal tiles in case of split interface
  * @h_tile_instance:    Controller instance used per tile. Number of elements is
  *                      based on num_of_h_tiles
- * @is_cmd_mode		Boolean to indicate if the CMD mode is requested
+ * @is_cmd_mode:	Boolean to indicate if the CMD mode is requested
+ * @stream_id:		stream id for which the interface needs to be acquired
  * @vsync_source:	Source of the TE signal for DSI CMD devices
  */
 struct msm_display_info {
@@ -35,6 +36,7 @@ struct msm_display_info {
 	uint32_t num_of_h_tiles;
 	uint32_t h_tile_instance[MAX_H_TILES_PER_DISPLAY];
 	bool is_cmd_mode;
+	int stream_id;
 	enum dpu_vsync_source vsync_source;
 };
 

-- 
2.43.0


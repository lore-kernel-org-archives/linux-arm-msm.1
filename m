Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727948;
	b=MFceqPbOQ00LLhbMypm71ng9jtWuwKM2mdfJvacSTtfiIftFd7b2tT4JA0LxKwxV//18
	 lZI4rdAdHt9ty6FwIUNFLbOqm/eMzz1DMNxKyXi7W6A69wKR+A1kZiAdfyeib9AidOPTW
	 2Cgb8/vF/+oaZKJcMHu1g0/pJJkqj+YcPtQuU18f+7Jx75T1+kjF3B/4NGW8onUREOGyA
	 gv0p38Wfbj9C8ZLi8GIeXl1j7SQwFNBAei1KvbwrtPLEXVXDIPZtjhRrc3RSsjlZeLoIT
	 2RIa8O1c4D2U6oo6E0Imv9szKsVMOtEIlbIYVJcPyiHpaT5s1mWTtUdS13GekVh6V6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UKJkNSd+xtRHoBAZQYZYI3CWZ4SzdPNZ2ZgJRGLWBn8=;
	b=S+c18687+nBDNYhzn4VbPlvr7F0+/lh3bwWalVfQZdWABpna/NNbNyNqui9qWmmVBjPO
	 iYkO7jlqBSKzrMZr1fTY+k1h7FGPTm4HRbtQEmJRdDVHZTdLIfTaa6kUumY2q735gsevS
	 JNfXd67CavaHRUyx5NhUUU/NWc7tJXYZTcoxzr3hgztJMlYZvNbhukWBvatfXiahDgGJG
	 hItOC8sKlGFrQbFDOwXXfN2WDfBC5Mn5LqdZK2SEowXSDag+S4mh62gnycph7cDYpgENZ
	 IotvFid58xz89sALLyEdbRQW4bOBEbFRNhfq+zuMXKmtbL7Mj06OooxkqquzGVM214g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCyGemaO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f52d2yB0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573C2606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 573C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCyGemaO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f52d2yB0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86PSda2547890
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UKJkNSd+xtRHoBAZQYZYI3CWZ4SzdPNZ2ZgJRGLWBn8=; b=dCyGemaOjgz1MFzV
	AJN0+lP7RZ4DVhDFW2YCaU5SVWror3y9vGFCSjH0zMvaCLN7Mf9Om4XG03VAc1bD
	OWv+Z7ofG9tH50aqieK3+WirXe68D2sIjfo68IfVIa45iXCor0Semo3TO24KlMim
	hyqwFm+iuMarHN6ZchiztdCHflVrNO2xDn/e3Tqu2FNcVsyAum3kw3yccLtiZIvm
	WmsySSpRJ/GPv1Z0eE8/69yCQQ4XsIHLK5XT6jPbNGH+joxKI8UBRzBVGlLTu+ZD
	jySnxH1LkDb54KUIhY7JSDfqG5gu37BjbKNcCHpTH4GDAHr9hB+ghkhvVj9ZEa6t
	0mwyUg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3banm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:05:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495a1f5e47so639983285a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727946; x=1797332746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UKJkNSd+xtRHoBAZQYZYI3CWZ4SzdPNZ2ZgJRGLWBn8=;
        b=f52d2yB03Iun5XGVnf1JmITrhjFW70MyOhB1EO4JUhskFJBZyk8i2LtZYAf/AeFOPF
         eS84QJMr+o1RH1qdTgwC9hBfGpOOH479oHmAbe0TRl4oZ/5DLbAFXfY+Z+4fy3JDnxaS
         hFYZ2TIf+Mqrv0sRWrt7NlmIkgkQC3I6ILl4+FlqeIUXRvpoueBH9r4VKAAZTL4NfFaz
         B7+pSOqJIeAsCENMALVI/inZC+JkS1NHlsmRL6Z06L1Tq/aeIiZzUDsMJy4Mf9SdQu3H
         PfUqvxTumbyK8hVwuLi1u4rw5wQECJlsdfmqLBL1unMVCRFnZ6KN/aFTRF8luAb4IBNR
         hAtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727946; x=1797332746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UKJkNSd+xtRHoBAZQYZYI3CWZ4SzdPNZ2ZgJRGLWBn8=;
        b=c93Kq1QH5nJ7eAUHGs6vn22N4XJ3F8dSyYf4rZPkPxNDxHqsKqYM8QXiVYVXgF7ibP
         72wmYiBUtpMe4yU2PZtGZ4H/g9tg2/SoTsj6+rnui8o9ufv8mObJS5PoKaHrElh7XFa0
         MJ30rvOJ7KcYH6tWFY32O9jQfCjjl0GsvKHxdRPaXbfRLdKZscJ6Rx8Mv2Epi+w2dR0N
         xg9w9QrSByz5r3H1+UXS0Du7gA3SuWksAsAhSMMlcMMGn9BnCTNRsJ3BoBqQfpMc+oGb
         8Ay26Pk0fPRsdlfjHJc30/4+o0L6b8TBmhT5BH8JsHxZSjamGmHhk5YXGLJ18RA+inNs
         5VOA==
X-Gm-Message-State: APuU4Z/OWlNL+0oEoSsc3BbKCpWG25Mzq9OYyDcml9O6mMS8UZNm+fXc
	1Vn0KsT2sJ3alC8BggTNxI8JwdAELAaDUEknslJJz7T1vwKTNwY/mD5zy2hpg3m1/LfLQx2L5iY
	knYhIyQzTJnRH7+vQI5pK6asE+Uy+7GZPnxVFgLo+Xi7/gU6LHGIQatnMecux6/JSmYR6
X-Gm-Gg: AZFdTZep6dT+sr7c29nqAyEGBJZwh+poOpDHKzkezz2FSPy77CBrpXLd3S5i74Wt5ck
	qPx02TZ9A7AvAYtrgAoMYXhP3hdbrANsyiUy/waQEycZES6Db6v13YsGQ6VcbKFz3qL+kGL4ym3
	kU3ECdjFAlEWmbwhLXyMBw5i8yeR5WBfFgZHsMSxVLJYMUG2UijYARtyFfoCXJy9bDOz7PkPnko
	W78zO1YG3OhvpgGpSDQwSLS7Ml7nNpHn4hm7sDFbdjls1LNCRadhGn7KaY7cwHOaFndweFIWoIK
	ApHkagV7vVPaTZ2/1xo2MB6C0A3OHTK8jZrybD06GBrsEWsKLVlWNPKRPVfu7EJ2cxcotjO80iO
	zOM3UfiXrRYrdtm8sZVqeFFSiR2S8K1Yq2Dm2EznuHPLIR2d/I3c9xRFNhDRxe2dXYHaCL4slJ8
	E+A8OoMYl95dZHwvCGunIAG3smK6DYV4UDbyS9
X-Received: by 2002:a05:620a:390e:b0:93f:31bb:e3c with SMTP id af79cd13be357-94a82f145c2mr2016071485a.68.1796727946381;
        Tue, 08 Dec 2026 03:05:46 -0800 (PST)
X-Received: by 2002:a05:620a:390e:b0:93f:31bb:e3c with SMTP id af79cd13be357-94a82f145c2mr2016064485a.68.1796727945701;
        Tue, 08 Dec 2026 03:05:45 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:05:45 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:25 +0800
Subject: [PATCH v10 01/31] drm/msm/dp: skip sink requests while the
 mainlink clocks are off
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
Message-Id: <20261208-msm-dp-mst-v10-1-22c4606f51ac@oss.qualcomm.com>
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
        Joonhoe Kim <26rote@gmail.com>, stable@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=3144;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=LQnqzH0tLV0sgt1vAxEBmNUHm5eloboTA7/9vvi4mzE=;
 b=1CDaR2cpddhdvfxMF3VIf+tcbMjRFl5enb+fBQF5Gn8R3sSsN6TP+67ACWNvEKUw3wQbB5M4a
 lrF8Sv3yfInDKdIvkWX4FhPyExZGUlCT4AWxYl3AmmzlXqSZwWVCmPi
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/AFeNYOhZy56
 Rq69eG4W5aJV4kSr4mynDt6wPhcGhujlvfgwpND5g/tZfLZOh4c5Wa74qRRILVmFZCpvwEU1gC2
 hZKTYdkHd46xY6Ua6RYLTicXCswGSyJ0cpFCDKrnK3KaqkxI+QntU9px42/4czDwkB/VDqksB21
 fKBgkIU+pH9VCWXxFH1f3FjA3Rzo+AwGUfVgNHq3rVZcZJztIY8+kP+U4GmM6UdSBVR7BqkeoUh
 GC1vhzY2RAWwklCMpzStWR6MjKBeWtJLRp/Znn8onl7fe4+lc0ECkUOby9JR256/1vnb4b3hMGA
 t7h1hLF+iAUVI1RY0t/gToptdIhnH8in/MZBfyymV7aXJFV8ap7Dzeo/8T22l1QI7n0ADvx1Afa
 U09ATBrzcdSxfLw06nYem89OIsK2NVJRFnoXpLai4Wni5QD8MqYgPgxMj4h8qRaZLCd/MCdeD0d
 WaxI6VKI56uzTPXF6vg==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17e48b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gFHGZmHKE-3D3zYqEJ4A:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: dB57RV_ln-E85RDjtoaMC6DYafEL3PqI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXx3pQxsBvdgaD
 wpiCqDvOvqQAf+NT5R0W1CBuDsBmcW7vMbJqO6RTf/eMtek7l7TlPO4PCKB75PnlTHXzL0X+iHw
 H0gALnEeAal8orFR3emJZE3uQldgEwA=
X-Proofpoint-GUID: dB57RV_ln-E85RDjtoaMC6DYafEL3PqI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

msm_dp_ctrl_handle_sink_request() programs REG_DP_STATE_CTRL from all
three of its branches:

  DP_TEST_LINK_PHY_TEST_PATTERN -> msm_dp_ctrl_process_phy_test_request()
                                   -> msm_dp_ctrl_off_link()
  DP_LINK_STATUS_UPDATED        -> msm_dp_ctrl_link_maintenance()
                                   -> msm_dp_ctrl_push_idle()
  DP_TEST_LINK_TRAINING         -> msm_dp_ctrl_link_maintenance()
                                   -> msm_dp_ctrl_push_idle()

That register lives in the mainlink clock domain, and nothing on the
IRQ_HPD path guarantees those clocks are running. Disabling the
boot-time mode for the first modeset from userspace turns the link
clocks off. The sink answers the link going down with an IRQ_HPD
carrying DP_LINK_STATUS_UPDATED (DPCD 0x204 = 0x80), and handling it
walks straight into a write to an unclocked register block:

  [    4.572532] [drm:msm_dp_ctrl_off_link] disable
  [    4.573756] [drm:msm_dp_ctrl_link_clk_disable] disabled link clocks
  [    4.823194] [drm:msm_dp_link_process_request] sink request=0x80
  [    4.823199] [drm:msm_dp_bridge_hpd_notify] 128

The board hung on 3 of 3 boots with a 5120x2160 SST sink attached over
USB-C. On the hung boot captured with drm.debug=0x100 the printk ring
ends at that last line, the drm_dbg_dp() immediately before
msm_dp_ctrl_handle_sink_request(). In the RAM dumps CPU0 is still
running pmic_glink_altmode_worker, holding the bridge chain mutex taken
by drm_bridge_connector_hpd_notify(), and ctrl->link_clks_on is false.

Bail out when the mainlink clocks are off. All three branches need them
running to do anything useful, so gating the function entry costs
nothing: the first one resets the controller, which its own comment
notes "will need DP link related clocks to be running", and the other
two retrain the link.

Everything else reachable from the IRQ_HPD path - the MST ESI handling,
msm_dp_display_process_hpd_high() and the video pattern test response -
only talks to the sink over AUX and keeps working as before.

Reported-by: Joonhoe Kim <26rote@gmail.com>
Closes: https://lore.kernel.org/all/20261108011501.4466-1-26rote@gmail.com/
Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support")
Cc: stable@vger.kernel.org
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 47647fdec9de..185d2dd55feb 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2321,6 +2321,12 @@ void msm_dp_ctrl_handle_sink_request(struct msm_dp_ctrl *msm_dp_ctrl,
 	}
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+
+	if (!ctrl->link_clks_on) {
+		drm_dbg_dp(ctrl->drm_dev, "link clocks off, skipping sink request\n");
+		return;
+	}
+
 	sink_request = ctrl->link->sink_request;
 
 	if (sink_request & DP_TEST_LINK_PHY_TEST_PATTERN) {

-- 
2.43.0


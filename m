Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728018;
	b=zdXqn+8eKpMHdPNyBMIFiQyss9bFps6zSJd6wYWBeqnrJ8vKL2oOMR77QCE6Z1v1I7tG
	 icDd1SfYJMa74s0UAZVcMKS2oOzoZ0erfj7UjO3Qhj2luOm+ERNTegy/9/Mzl7utRZ4fv
	 o7O9LRiTKczUFt3k80grfEvAi6aGYT0SvSQRgCkSD4tAtrj4VXPVnBIi5wFxAEbqZUtj0
	 Gm8OWTk6QCvmG1ofiIB7DccOieUfRSN3BWY4WG+rQ++VayDqMCyYkFsqVyFAjKFHhh9If
	 xWf3EJWfqlUxr2jBmFx+Gf05RozTdROLA+L+DQuysVX5HmM/gZrrGoSWa5R8/cwn55Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gn3THCYh3qTT2YvtvLWHN5pOZBv2Lnvog214YoYtky8=;
	b=fC3+JM0gWWFNFdJzXspFHj16GV4Hf5HgwxAfRmX95U3pXGDzeSQK9dhOTNZsRAncG2dq
	 ZQyH5ljqIUJJplz9ZxtnrroIHTFmKM9jt4O+8o9R+XO6qKuJeUvBedgJAfkaPwIbgExe5
	 LHIPPQoLInKWv+KLlH9q0eVHDimV/oxKZxYfbkVSfYR/jvfYcF3wMZLU7cQYF7HXZyh18
	 aN5+nzRXT3saMEcsLqctM+/cLtqL6H3D9Qzuv4cP5lfdoVVGW1ds3zSN7pCP5hLwbuOLp
	 QCyBt5wSIYjGbMK/F1DEvOpRJLQtXwD+Uxd1V8r70PyYESRz+0oPV/c8do0S2FzrgBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRUlN7Qq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QCXal9dq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A25606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A25606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRUlN7Qq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QCXal9dq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G4ci226228
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gn3THCYh3qTT2YvtvLWHN5pOZBv2Lnvog214YoYtky8=; b=XRUlN7QqF2KbN3Bw
	1BB/rUkI1HkqZ4KW7BFIPtNkCxN2RSZ3JJiIROxM18vrBqzrOk4Y0Cwo7FpoOTqJ
	/ro0P64OyZtVuK3KEstJgkihY98sv5b9nZeDlILZ52b3XQPnW1FejPsghqCVy/v3
	Miq8RbKiNo4gn7t+5voHf+KgwEwL59Nyw7H1zlCGrV+BLVilk6AH1+tLwD038/tx
	YKIwDS0LhLzxLS2AO4Kgy5BCce/IYnvAXk4G0laF+/BCc2+J96orW4gWPK0CuhPh
	7kzf+xXV6Rzfgcy+Q3KHQUFy4eOihGnIIa6+dyxo17NDv7LN/RoA5XybYxd2Sgvr
	bmTR4Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygjvq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:06:57 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so639315885a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728016; x=1797332816; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gn3THCYh3qTT2YvtvLWHN5pOZBv2Lnvog214YoYtky8=;
        b=QCXal9dqkM0snvGxgJKQRadA2o8G6r7c4BiGAYiEHA1HsX18jEjRkG5r4yDtEzsMmG
         TIo5jowB+b81YzzEeXk0i6FZrNnCz8tAcnj4GMW532+Rtj2q++o+xA9Z65feSqCTEDrR
         DG0xrYlJMhFukzlZnprG0I9+eKG0BK6wOSEJYluksO0qlGft0cwhRUbdl31cFZzJApf1
         r29nW1gOcJ6E9egLDfz9AMkfo7dbosaF9tqBHpasEmXk7L2ks9a+HsY+uRG1rIFlVCVf
         yCFile3zOaiv+pFoeAOxWMwjryFxTUbJD3iycEoYj3lfTYW+38LJJX02EsBmBogdnSe3
         Ca1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728016; x=1797332816;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gn3THCYh3qTT2YvtvLWHN5pOZBv2Lnvog214YoYtky8=;
        b=KV+077qWwl6yMwDD0ywpwwtgOmYsh016Kws21aiUVZZc9A9t9IsQdQXa0CYgoVWa7D
         vF8egvasVW9S979VL5tb4lSXczXxdJC92+lp/4zbSsxkKs8VhRss2+gnVoX5PMiu37Gp
         np80XAKzoMGsjIZMnx2uLWDYMJ3nNIoY3JelxjvwK0egtmsvOaSQSiOZdMbvbEBttOxF
         DzbdVV1kxhiEAhLPv9nyhSaRtbNNCdCBWqO084KDrOkggkRnKH/cjUsfqwSk+vf67WaX
         j5XYWbNvgtNCyQDq152LpRHko2lAkN8qdTIT/Gnzo2wVCODYyU4Jng3lmavq/+Vmfd69
         RhNQ==
X-Gm-Message-State: APuU4Z8734PR/45qIV0eMgmrREqZJS8EVKDwZ6wR+3BfICyIeN66uFUr
	76Lehqo8U646AolXTPVCKtLsRoyn4BREBQW0zyIxFC7BTftRaar7aBd6V2ptQTkTvHGaB6ueusW
	1ffSudZXrqvvrPhEnN7Yei4d4picdKIJte3xT89DcoVXrnE27SDepP4XdAf7xXon1X1u3
X-Gm-Gg: AZFdTZc9VqqPCQt7f7kPk85UUaDZyM7pFIk4bA1JcKhl87cDsJMw29hH2itlIaBVW9c
	4oNGTdIAc+Ja43MERMQ5H/Etp3Zl0VlXbzFJvxyKEeqyFV0n899PnTRXxWxjFYlAy7aWsMYFfeh
	Os/oCSa2zr/WW19QCo8ZRff64zlNzfxZFJSlCykpFCb7eosCCYsSFl+qmW0eHwL3hUucxD66r/M
	vw48FsFswQoeXD76/76FqZaXuTvwlF7OrE/8u8aVcOkTXwTKbHk64TE9GfcV6+KqjgzV5AfagcJ
	hh4+J5kNrE0UIUjltXt90yN9hzn5Q/VCYDNOTDbSPQ8RxUpyatcc2RZ/NicerPnHeNOn0ADOpr8
	yNybWKTAnbxRPZysyj6L0Z4k233CBZjkcjv9XfjmHARHIzacF2ZXZRkH1C0nwfCzgO5MIumzpvG
	CSlhf2QoPU6jeIeD0twXSLDSnXflAgyZvMQz0X
X-Received: by 2002:a05:620a:44d6:b0:93e:c12c:43fa with SMTP id af79cd13be357-94a82f4365cmr1984055585a.71.1796728016497;
        Tue, 08 Dec 2026 03:06:56 -0800 (PST)
X-Received: by 2002:a05:620a:44d6:b0:93e:c12c:43fa with SMTP id af79cd13be357-94a82f4365cmr1984051785a.71.1796728015947;
        Tue, 08 Dec 2026 03:06:55 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:55 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:38 +0800
Subject: [PATCH v10 14/31] drm/msm/dpu: pass msm_display_info to
 dpu_encoder_get_intf()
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
Message-Id: <20261208-msm-dp-mst-v10-14-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1951;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=kSG1AwjhdD6UXXB/LAoKM+KcPZ/iXxLYW1hElXuN5Nc=;
 b=syGDjGsCulCWP9z58wZ5WoxvWHG4jZ1ugL9J0EJs/h2+WFv5HBrIlca6MkLqWcI+ilIY/HBHx
 cvrTozcg9USCyGpAZdGjAS3aoRn3pPO1UWEbKIHanz7+tjj4EB0f+ph
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX5k59qZAoXTDY
 mW8L3o8MePgZO3KF5+Pl2Zm2Stxwf9yNrs4qnb9f7ztF2aS/xtL4j7OXdvwm5yMpiMWkwa3TxXw
 rAQo+5W3VkO7GbpQju5mcntqShBD8v60gj1nufgCe0CznqrxUeHmem7YsRMI0jN9XJBGj/bkB/B
 +ozEwAilz6L5F89JDMaffNmy0oqxQ/fpB5opZojuDbMImwQXrxudqO1qvPpuonz0hpGwD+ZvBVl
 OPj2keJMeOcZvcsy+LiEZ9jCY/KFwqzlYXyXf3uPFGUb7QPElw0+9AzXNi2DWIa1ED0UXAkk2kh
 aAJGt8Qp+KY2UZC2jFrhb0aKTAYyuzYWv5ctT3De19R709wdbrPtLcPiZL54FdSJOyOmO7mUj99
 trjgsWQepv4ePkJ9rQ5CzjKzkXZO1lr8me0OnJTEwyyceM8bn2P3QfawqEJEOcQrHpK/jAcSp6j
 7SFRcVQyxe1JyVbEd2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0vF81GUwoLJv
 634PozoRPOginPmOguka+Iy7MVeKKZCba94D73Tfa/5MO8yXCtYYP4bOAmGcY/InVdV6sketsit
 iIOYH2kFxHtCIA/uIaFbdgEyEjELgkQ=
X-Proofpoint-GUID: O2Ffwp5ZvckIYGgTv4esLpGr7eN6MWiw
X-Proofpoint-ORIG-GUID: O2Ffwp5ZvckIYGgTv4esLpGr7eN6MWiw
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e4d1 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=TTd-C8IxYANZTSfMnlIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

Derive the controller ID from disp_info->h_tile_instance[index] instead
of passing it separately to dpu_encoder_get_intf().

This removes a redundant argument and keeps all interface selection
parameters in msm_display_info.

No functional change.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0a6be69a3e83..5e1c98371181 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -1435,15 +1435,16 @@ static void dpu_encoder_virt_atomic_disable(struct drm_encoder *drm_enc,
 
 static struct dpu_hw_intf *dpu_encoder_get_intf(const struct dpu_mdss_cfg *catalog,
 		struct dpu_rm *dpu_rm,
-		enum dpu_intf_type type, u32 controller_id)
+		struct msm_display_info *disp_info, int index)
 {
 	int i = 0;
+	u32 controller_id = disp_info->h_tile_instance[index];
 
-	if (type == INTF_WB)
+	if (disp_info->intf_type == INTF_WB)
 		return NULL;
 
 	for (i = 0; i < catalog->intf_count; i++) {
-		if (catalog->intf[i].type == type
+		if (catalog->intf[i].type == disp_info->intf_type
 		    && catalog->intf[i].controller_id == controller_id) {
 			return dpu_rm_get_intf(dpu_rm, catalog->intf[i].id);
 		}
@@ -2672,8 +2673,7 @@ static int dpu_encoder_setup_display(struct dpu_encoder_virt *dpu_enc,
 				i, controller_id, phys_params.split_role);
 
 		phys_params.hw_intf = dpu_encoder_get_intf(dpu_kms->catalog, &dpu_kms->rm,
-							   disp_info->intf_type,
-							   controller_id);
+							   disp_info, i);
 
 		if (disp_info->intf_type == INTF_WB && controller_id < WB_MAX)
 			phys_params.hw_wb = dpu_rm_get_wb(&dpu_kms->rm, controller_id);

-- 
2.43.0


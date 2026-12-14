Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262864;
	b=s0NsK+Zv6wRpsgB7eAtS4ba6QiEpnGCzzauighJiCpXJS6HO2atun2v1IgH3AyrjjALX
	 6sj7iXsGp3Ch6+5EEBfS8re7nh/yS9McdvghlGrJYNvztIH8sUq7/AlGlBm2O6TRvG6mz
	 CQTRP1i2hV0MPUJrWC/V3Kf71EFif/GmFPAIhPxoLP0HjyyRxRVBpOgdlR1Opef1gdNv4
	 o2X9lPsW7Mx+dG5M8FyNPtp5kVb10AzT47VYYRxsLOKooaJajljkBTMwZ0g7iS7nSyKR4
	 w/sl1V+GY6uZIJEVGRLliAE1j7iLTz8at/2iuWv37L5RMhgokDYXrPQMG3hz6E3Epjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uaaTZKNfVsGNFdigz167TzEkOVPY+xSkdxwUfqwdpME=;
	b=OVTC7v+QoHSrBHa28u6sXABD2/excSnuO722bpms1aqSpe8NV5swWCgv0wEUMC54nNiA
	 zU+E8bTddLv4M7AF0MSO0YO5xcu0Zk15WE31judpUKTuRLX+CwtyHk8BE1U59vqUFDAC0
	 fqQZqNtJjIcGZ47a5D1hlAC9EiCJMvWWdiBKB9tif+U2ItGuCoSTrsZN0nZbaBvlx0Twx
	 RWhsIGN+4KiFZKlJtJaAsVAR9cxKJm67tljI28WDEicVuiDga0P/5tZJDs3PfRgw1Lb8T
	 QSoMniSiFpKZiEkNrI8Kya3MSF1L9tmjUqAz5vY84XyItXlmA+pDgix8aBAMkjRM+sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkHbkmm+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkPBG2e3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E188E606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E188E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkHbkmm+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkPBG2e3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjr5A3671834
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:41:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=uaaTZKNfVsGNFdigz167Tz
	EkOVPY+xSkdxwUfqwdpME=; b=TkHbkmm+aTFCoQ5S/7Wz5jZuyr7Ll5/fbp8bql
	bXCW5b++gzgRZLr+AjJzDfRvCtyFh8iYNFLiS7X1edpm+p/J68JEYOlALwpU+AXs
	bXLDHUhv9NkkjtoraS7Jn6OpJTuSle4EyTBSF61a/qOG7VKXoiBtICRScBLhC4ln
	YZRzs+PHFJ++Jh1S020mZ9tmady8gXzqC+Dm7BtgtyWfF93qw+PqQjAnSdBXTlzm
	SqDi1n9Cufg5d6h1XbTwHUj1DGm595fJratMQn28P06qLWc3Ff1iL7S4LeQYD5Jj
	eeDPIP61/buBA2Q5ZeV7mxfj8a7O6o6/1o1+iq1h1qYaPsWQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ks3dc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:41:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5383d650f2dso69973091cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797262862; x=1797867662; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uaaTZKNfVsGNFdigz167TzEkOVPY+xSkdxwUfqwdpME=;
        b=QkPBG2e3m8r6QVCjvkM44H4JOWZ4gmUupbH5jBYiTwALFqLPqBLRUu2HmAi7w1o3yA
         XNw6CH4/thzJJiXVcD9Npj0l7M4GRlU1S6c1FZqn4m5zT/0YCnT5hgfUygdAkrY3HWc3
         PhcbaaH5kKgdk1VGRwfjC/Wwr51DKmcZQGTm3grgwOCwsQdHnHX/YcpDGrRUmuezAE/x
         ndB04B8uZhnEDuAmmzd0RVXHIwQQvz9UENXXxK3LbbcWNXh9m85KjrsKPGl0BcHaqd1U
         HCRNMI6fWsVuFTpQQS2XCAIS/7x7XIxTEE+phgieEHiPbf1gcCVZeb9v4h22sKGPAgdp
         ZvrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262862; x=1797867662;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uaaTZKNfVsGNFdigz167TzEkOVPY+xSkdxwUfqwdpME=;
        b=axRRteDImXT/Mt/UcZnl8UHl2PZ3tDh1PfQRvLD9JPscl/ey2g6kXG+8aqAc867aT0
         stxduIIMahcBIQ5Cq8O1GATyNokNVUd7Jjan1tuNMP8z5axhQuNpYL2Uhwk0QX7YycSl
         yTWekEkdv3kW7e9tqsWJoQxAphdswIUMeN8pl7+zL2S3eFat9eQE524M3D91M8bj7Bdu
         A4qaaCyuYD1J+YJnCirRRTC/6RyM1ByxbCc/zHYBi5RKd5ZanijwyrHS4TRRrzbWoTVJ
         G31YyCRUYzdgayv20s8ocn4WB20/f5fYJVu+OG1uOjAsdEcqmi6J2vBhKkHq6ZHiXJCn
         v+SQ==
X-Gm-Message-State: APuU4Z/xHJUJ/UHj5F1hJtq2fjnhcqs+z4wyZmBytG0PywX1KP1GiT4K
	dAqEolBwFkmeXsHINsv1F2gq6xOanRSZZCrhBK6C8nU7NZwR5g+LazmSRrMK62m1boi37eASRik
	VN6oaabrZA0hhPKUbCn4HagZkxWTWM39h1bDuq265tk4hYfnpwCFPD+Qg/KLcVbJDnf7t
X-Gm-Gg: AZFdTZcrO2/JHL7b4VvQfhGLZC8fYkORjhfTLrAsdLKuh+Wv3BLa8vgtVrmTpcAyNLF
	9QjyOtQnZHgH550RPmJtAXxAf/UrR8USwhobRMqLsxZX9vcvDXHIYBoYEBrnq7i3zM+w8XQS4so
	ovCVJH6m+GSrgRc+Pcryj6vEURCsqDA6G3dMbisNPsTTOEBlo+/PWmjENIui+Uhq0mCOJk2R/xn
	U9t/JRyWGTVVR5dgbEbeitL5UVFdY1oQOjUtOJh2Li2ZTRjrN4oAesUqtYptpJbhBhfF5tmCRR+
	6qzBfE8670vD2j8dqhZVQTHBqbD5rY8aV7QIavlJcVpbr4adpq9SCNgdOvrMjoLcSyqrpuuWlGR
	fXcVq5UGpNLYxNtoN83It15qERbvzJqHhktsHgnPNO7g6jk34JYDhuztyL2VQzM1NQIukXq4bNg
	sZm/oH/ckC9NfE01z8OMQYe3+yi5BkExuyoGS7zeAajtjVNjlg5K9Ir7wIwdYO6p9lFyxJ9CckX
	w==
X-Received: by 2002:a05:622a:1386:b0:55f:62f7:6260 with SMTP id d75a77b69052e-55f62f76539mr78556641cf.66.1797262862074;
        Mon, 14 Dec 2026 07:41:02 -0800 (PST)
X-Received: by 2002:a05:622a:1386:b0:55f:62f7:6260 with SMTP id d75a77b69052e-55f62f76539mr78556061cf.66.1797262861438;
        Mon, 14 Dec 2026 07:41:01 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm323545915e9.3.2026.12.14.07.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:41:00 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:40:55 +0100
Subject: [PATCH] misc: fastrpc: hold a user reference for exported DMA
 buffers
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
Message-Id: <20261214-fastrpc-uaf-v1-1-336423ccd663@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAYOIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3bTE4pKigmTd0sQ0XVNTEyMzc2MTMwNjAyWgjoKi1LTMCrBp0bG
 1tQB3+/ReXQAAAA==
X-Change-ID: 20261214-fastrpc-uaf-554267346030
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        stable@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1693;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=AZ7lxEhz503ANzsQ3CWMm985WKoEomd7WMjOOHZ89Hs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA4L/MvajXCYyBslXaoh+RKf1NTs44o+j5q/T
 rXQILQegAGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOCwAKCRAFnS7L/zaE
 wzf7EACXzRYc/RVDJZPuMfVZ3x4TZLUYPUG08ZabukVUSXDzaWu1rGiE2XjzqO8jZ8UL49QXA4N
 0aSTOpuTEiw9IaBWnToiKDYeIxw4qByJGjT2bgsURUYd9IvQ8tPpo71znVoLZKN0J0uCBmV7Ei5
 pRr3ZxlJu2r7VmktZ+9s+DTEyEIigGuMfjKiKsUO+5CZwETDPV0KBTPnsHOW4MeIH7S8jO4hIda
 4g2YY/aEoZHXw1sLPl7uEN3qBIUhxAcl7rAJ4f6geYKndbjySOHh/THLkhh6hp4R+bAuMz5gOYo
 ltw3lw4VqDQC9x9dPWHOg15IDj7uWkZiknNtqKX0lty2612W9J5h/BuXtxTTLIC62hRHb+PRd8G
 eGcBfYmUD9Ly3e+p1ZHmjq9HIodBE6JA9Ln7I+YN8KOD/axuiS3DII4A9HLjBuo+u0cQJIiYD2C
 S09AxBA51InW/JKIT8zRilPvWuVyqsiEex7lDxZpqpL6c3eZ+/BbP8vrATvkqGy2C8toolhMW1u
 uzAIvTeiNMQox5v+VzTRt8GoeYVFs0411IitlXIfB73WVqXw+Pr7uddTMo9vbL/xmkewLOdpjKl
 sEQDHeQdsN58+KfLDUvFwWSKnB+WPj+zRef2Ty4/H6yyIIySxwEjZZavydLS8+TNBYggAwxn2fh
 uLWNXs7S5PYpFMg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX79r/S/96agAC
 5Lb5CYWyBzWiZ+0g9Diwo45UrJnupr1wRH+ANnEwjZyHQ8Ksc9GQnUKuLzCfXWmM1uELSa2e0l3
 iMZ4OBTqlhyTROSZKFIqd7QV+Ug/CpTLDXVhm6N3p8EBNSvqYuFhi0hak/B6rV724ZXdO5Y7l5Z
 BnfMgc9lYZNRKlMClJIjrF/nJW2wgPUoYCMLW4EYgdVh7+fzYNe/G58a+ZNww4vX07F/xSN6FTs
 AD02207fmDugME5MDn0a4d8O8wQkt30Gc6xX575ojQ8Cre2M/8RIBUZECCHkzsx+4v+/vBHuARP
 fKagESwUOQ2WEDsq7LvILTuK3lKTgPcmAulEqXQ7KFHdX2qsvYh+kKps93RM32pgOJWM0tolzls
 /AHJf/wx93X6IdFTPXzCnoOkw+I2+RLctAA4PLvHB3A6nHWmteMRpRF+M2tyHrcf4jcly/MRYQb
 5fiPay4nvbyw//suWcw==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b200e0e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=dZ6x-4DbMTBakphxtDkA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: JJRmwtnkNnGBpc94grMbUvs3p3zoQ4bh
X-Proofpoint-ORIG-GUID: JJRmwtnkNnGBpc94grMbUvs3p3zoQ4bh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX7MWE+PQP84Z4
 hxt7l3Mv2WYiu8tsmSAqSQX8qVgsw6OqgPa+9Saj7O+wbAL/IdpolKEzXEWCjopwHzz3KXYVJuh
 S6tGKiQMju71OeJvsxvzkGUK5N6ZqpE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

Buffers exported with FASTRPC_IOCTL_ALLOC_DMA_BUFF dereference
buf->fl->cctx on attach(), mmap() and release() but don't hold
a reference to buf->fl itself.

If the device file is closed first, the dma-buf release results in a
use-after-free. On Seca this oopses in fastrpc_release() when a CDSP is
stopped with cdsprpcd running.

Take a reference to the user for every exported buffer and drop it on
release.

Cc: stable@vger.kernel.org
Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d7501db44e7441613c61c63b6e42147..7ac72ed57c729badbb279ddceb4e0bcf8751dfa7 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -871,8 +871,10 @@ static void fastrpc_unmap_dma_buf(struct dma_buf_attachment *attach,
 static void fastrpc_release(struct dma_buf *dmabuf)
 {
 	struct fastrpc_buf *buffer = dmabuf->priv;
+	struct fastrpc_user *fl = buffer->fl;
 
 	fastrpc_buf_free(buffer);
+	fastrpc_user_put(fl);
 }
 
 static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
@@ -1937,6 +1939,8 @@ static int fastrpc_dmabuf_alloc(struct fastrpc_user *fl, char __user *argp)
 		return err;
 	}
 
+	fastrpc_user_get(fl);
+
 	bp.fd = get_unused_fd_flags(O_ACCMODE);
 	if (bp.fd < 0) {
 		dma_buf_put(buf->dmabuf);

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-fastrpc-uaf-554267346030

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


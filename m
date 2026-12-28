Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436377;
	b=gMFLsNfbZCWuy0Wppz8dfKk7ksA8X+F50Ym/B78J7tzKW1yuCNS7+JoKjZxFL7etQRAw
	 qNxjbnaMh+cmvs8IpfQaItm/ZFIkRSU6PSTa95pbin34LcVpzSpEfjig2EdIVSOE9GQ4u
	 WsMYTHCxgydXlb4TD0V9+/fTJ/faYeVzPLcENe3OpmPjKNBGrk/GQmykLnKMl3kpcowjt
	 Ib+TXBr/XnJtUxM7tvNX3MwLtziJ2+n4P39AUX4E2lR/9Ea2CDg0dzFv4IJOQ0iJ7IwtK
	 g6FmNHszHkQc2uqktDkUiCWk1mcxjFY6P2qmBQvWTr9y8E5t/PrpkT6+ZPOWRj4kIkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436377;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=;
	b=L/5VDMmDeizIrXpigUiMxKp0VVTpWYqNMO7Jza2T027OUucgDEMXHM/mvsB+LylsB5CR
	 sZYRZYQE3Qb/OxHbSsfUQrW/XvwW+1wsFxavRczwbuCed0jdqHhF+896+qqX3+aCMBvGq
	 Mb7+oCn4Vn+sUhyqEGRjXbTUTgUxHjp+4dFdeRInnTc7xlcx2mRRiv6SzolX36B6ykDSH
	 PfmXBTLl6OQ2SmMHO+SMczt5xtVlSwVG2Ux/jSJQmXZMtBSF/s5TV4i8s7OgWQuxfZeoh
	 iJdYAixBMeUNYSFJd6cj1n0b2wNGd7k/zaBYE8CWltAHwvx5j6oXGHIq6K2bbeWv1dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZ29Yl3Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bT33FW0z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6486B606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6486B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZ29Yl3Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bT33FW0z
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p7wr106412
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:39:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=; b=YZ29Yl3QC8DqfWmV
	gMPSuA0VeUQSGQeeRMjppl9O7Fgu66LurI73fWr8PBOjRxkeWhfZXECeFyZXLGov
	WzxzGXa5U4J9f0C3yu1KmeM+LMxtvT2BexzCRqcphtMmGXioYCiioR/LUCiLFLtq
	fPT/A7G9XhLE85zjVzhNxWuI8H1P1ItTeu9JYUpN1Y5ofjxduXCGrPpS7RmxicWU
	uiBSoBMwHQTp8J6ctWVC9V1EX2vyxdrQi3Zc5tX4p6JeGVuXWPWOuc9YHP7Kw8am
	8yCMxLH8IcQgKWfTrl5xH5prOw5Gr24qfJk46TaqpUsOhK+zrjKEHx2LDB3YM3BQ
	oLGUVQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp49h2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:39:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc4d101c94so1211451a91.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436375; x=1799041175; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=;
        b=bT33FW0zHZblfqTuUwWcjA2GyD/sKQua3171UG8M4/oydimfkzJnlFleiiGMFCL2xs
         d5bNzLyk03t4mW62XbpbrqxBwoiyM3l7V90l47z6mk7Wi4yjBCv6XiTemHOb/4Ic8u1o
         vkJtLTNPbAdhgeHlVRil5TwOMjNWC66g+t2vHueOrShN4EYkAMArHqd/y3M8/S1UDmC5
         pnKJZsE1qStZeDESobDckcnefcHi+B3p/5vmZgfWfM3VdNb5c/vu8Il3iLkWBnHNsPUb
         KxcXx028BnRXlRcq7FaCSXe+UKWdCJrcqXez50MEOQEZTH7SN1mwOQmmoF/+u3yXN0zp
         5gvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436375; x=1799041175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBF1rHyVyolN2AmE9oQCR5thDNBm0E80wsCo7pOZzVs=;
        b=Gs6XZ2/F8jKlZnp0Nuq+w1ZhfqXLsdUBNmRvNX5ENd9rDUbPS0D9JjaelXBrrTOoKu
         SDGzpEReJNqx50Rk5XVLbzwnRq7UMUy7SEMin9gMeR5SbG4R3WyAHVZC11SoWG5VPYbb
         L/crvGkoyuiFbFmmcRpB1pPd+bUpmOblUYgJsy/YbpUBO+8y0ipL0bI7BDMV4a1cIE/D
         sx3cGX0MYAI8hoG2A6hwg3qkSUjRIA8GhQ3Lte2YClT+wfS1jdfBKdV0fEo6qJ7tNXcK
         mNHL/VaIw6bX5LpKOfuAZTqSkmw2WqYHcisJiFItDIGeer5ScM9srWb/UmeHp09uEqp3
         C2RQ==
X-Forwarded-Encrypted: i=1; AL+hErHcIOZB+STvoxGW2p6SkvJI3KeZian4ydvk3Fmi76XzpcG+24wZcYsHXd08gD/jP7EJUcfkMwVWfydhLZWs@vger.kernel.org
X-Gm-Message-State: AB4q+uG8n04MppsIi8D5anJQTQAOQRpIv6UpWXJfk7F4kgWbqF7gbbWr
	CX9Kxg147LijqgINiMyUQ9S8n/lkj+yT8HOZ6GopemX1MYWZf5yXhHdiORNwlxz0uw0B6ALWukh
	wYClo5uJlt9gENUb57WlJMiMnjx37tFM0Pa2qw/mJnlonm32X5qXE59Q+u4Zm2v57cboj
X-Gm-Gg: AZFdTZeCvQDx7rKFgzkGKFSGaw6OQkjSR02U5GFcRng5IgPpKHoZi9EbCCjWJAqJVz8
	+1xuA3ppWZJFVjogNRkLuqulYmNlLhqyHnvEq9pkCJjEZgASk6GrcVKAkfg+RLtJuBYNU7f2VoA
	6Y30Jior6GUioaI4H/J+vQnhAzI12tCajEB5hz4NpMy7Vk8hvpbt1EqMnYGi38zkqWpuPIYdyl1
	1ltH7+FVZ1JvtB3aShatpv2FBkVk4NZjkZalcmDoFG18FCjCnnKrnQ+/H/HFqOoG3U1gcU6IcDi
	jjGhVdAqzLKvOKWcjlKhWIMvQI7FJFD7FzkpNNqf6ueoygFPb2KqO/LE7hWWOPsYKi3iz59X2TN
	8G14F0MZivNy0oV6JQK+O9ZAB7VThQdJnZcjpwp8ltNXeJdzfzgyGUkbUTVjfZchMWZVkfNAsFn
	bn0rN9EB3GiV0E2Js=
X-Received: by 2002:a17:90b:384a:b0:3bc:7325:1d9b with SMTP id 98e67ed59e1d1-3bc73251e81mr3190497a91.20.1798436375390;
        Sun, 27 Dec 2026 21:39:35 -0800 (PST)
X-Received: by 2002:a17:90b:384a:b0:3bc:7325:1d9b with SMTP id 98e67ed59e1d1-3bc73251e81mr3190465a91.20.1798436374783;
        Sun, 27 Dec 2026 21:39:34 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.39.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:39:34 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:55 +0530
Subject: [PATCH v5 24/26] accel/qda: Add legacy shim support for DSP
 capability query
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
Message-Id: <20261228-qda-v2-v5-24-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, rob.clark@oss.qualcomm.com,
        lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Tomeu Vizoso <tomeu@tomeuvizoso.net>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436113; l=4483;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=UxFM9bZhoRpf44xSdHRlnsEy7C7mErND8gmQe07zzBg=;
 b=qlDarN4BChmPLzA50hoWukLw/iBEUNJGYyboAax4EUiNM8uam9QDM3Daps+SJS93NVB3xUl1j
 iCVxmNdxuJOATTWt2Ft9P0wii3Wx0ZKPx2KdXJClBFk+QgeN3jPzIGX
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: wayL65c110RE6GZfhyW1xo_uIvDV1H5A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX3VYglzpWrHz4
 ZPKKQOgoyyInz7t+oGBnfUQMh4mp2BqiKXQT/o6jvkcwtstWF9uZMXMCkwrDpuizOygSeRGDjMd
 3i1klxM+wWvNEEku71j/IbHoYZ6nLdNZaWC7N9DXGj61bmw+2SESTQE+d7ehxPR55/0FHHFGyv6
 LdWBrGkdYmEscX9nnOx7AtPMvpFjR8vi+13XSNQ0Rumz/zzceGevr+Nx9LVVxw8aMmhMm5w2mZ6
 K3z0Qi3ma1VpjM4b+w3eUk2NtT1bP/KDjbI8pBQFRdYDt+8abvnad8bOMh9ufYtvPZ/Smsg7LSc
 tMtiXVHoo+3EgRp+NOu0Oyfm9h8mnw4NjwJG77n73kQlOambsTMrwCZNKbYYWKRdlVpZkvBBw33
 hfIvRsCLSfD5Z3YuT3H9ZTmPZVmSOk7pRnyHYroZYwCbxC4Nulzs2e4kgRmPjQ/5InHrWBF2HvX
 K5ZNM5E3U65ocZ4PV9Q==
X-Proofpoint-GUID: wayL65c110RE6GZfhyW1xo_uIvDV1H5A
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b31f618 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=U4yWcFW1HpRfxSaVVWsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX4ro3rW39gKIl
 TlHe4yXcxGPrhTs2GMbwxkqSSOMFTrs2B/j7Eg1PoGH97e6JpBRZXnF8w1d+oAvLH51Hs6HbFXD
 1b2fGuDHnnaax8rbuP8EDCRXJABvp8I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Wire FASTRPC_IOCTL_GET_DSP_INFO into the legacy FastRPC compatibility
shim on top of qda_get_dsp_capability(), so existing user space can
query DSP capabilities through the /dev/fastrpc-* interface exactly as
it could with the driver this one replaces.

The shim does not query the DSP itself. It calls the same core helper
the native DRM_IOCTL_QDA_QUERY path uses, so both interfaces share one
device-wide cache, one bound on the attribute index and one translation
of the DSP's "unsupported" status: a capability fetched through either
interface answers the other without a second round trip to the DSP. The
shim's only work is translating between the legacy
fastrpc_ioctl_capability layout and that call.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_fastrpc_shim.c | 27 +++++++++++++++++++++++++++
 drivers/accel/qda/qda_legacy_ops.c   |  6 ++++++
 drivers/accel/qda/qda_legacy_ops.h   |  6 ++++++
 3 files changed, 39 insertions(+)

diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda_fastrpc_shim.c
index 9c2fd9722fa9..23587fc9cc8a 100644
--- a/drivers/accel/qda/qda_fastrpc_shim.c
+++ b/drivers/accel/qda/qda_fastrpc_shim.c
@@ -515,6 +515,31 @@ static long qda_shim_mem_unmap(struct qda_shim_file *sf, void __user *argp)
 	return 0;
 }
 
+/*
+ * args.unused named a domain in the driver this replaces, which stopped
+ * checking it once the field was deprecated. It is ignored here too: a node
+ * serves one DSP, so the field cannot select anything, and callers that still
+ * fill it in must keep working. attribute_id is left to the driver, which owns
+ * the range.
+ */
+static long qda_shim_get_dsp_info(struct qda_shim_file *sf, void __user *argp)
+{
+	struct fastrpc_ioctl_capability args;
+	int err;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	err = qda_legacy_ops_table.get_dsp_info(sf->session, args.attribute_id, &args.capability);
+	if (err)
+		return err;
+
+	if (copy_to_user(argp, &args, sizeof(args)))
+		return -EFAULT;
+
+	return 0;
+}
+
 static long qda_shim_invoke(struct qda_shim_file *sf, void __user *argp)
 {
 	struct qda_legacy_invoke_arg *largs;
@@ -602,6 +627,8 @@ static long qda_shim_dispatch(struct qda_shim_file *sf, unsigned int cmd, void _
 		return qda_shim_mem_unmap(sf, argp);
 	case FASTRPC_IOCTL_INVOKE:
 		return qda_shim_invoke(sf, argp);
+	case FASTRPC_IOCTL_GET_DSP_INFO:
+		return qda_shim_get_dsp_info(sf, argp);
 	default:
 		/*
 		 * Includes FASTRPC_IOCTL_FREE_DMA_BUFF, which the driver this
diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_legacy_ops.c
index 7865f16dfc50..f4b68e0954c9 100644
--- a/drivers/accel/qda/qda_legacy_ops.c
+++ b/drivers/accel/qda/qda_legacy_ops.c
@@ -192,6 +192,11 @@ static int legacy_invoke(struct qda_session *session, u32 handle, u32 sc,
 	return qda_fastrpc_invoke_legacy(session->qda_dev, session, handle, sc, args);
 }
 
+static int legacy_get_dsp_info(struct qda_session *session, u32 attribute_id, u32 *capability)
+{
+	return qda_get_dsp_capability(session->qda_dev, session, attribute_id, capability);
+}
+
 const struct qda_legacy_ops qda_legacy_ops_table = {
 	.session_create = legacy_session_create,
 	.session_destroy = legacy_session_destroy,
@@ -205,5 +210,6 @@ const struct qda_legacy_ops qda_legacy_ops_table = {
 	.alloc_dmabuf = legacy_alloc_dmabuf,
 	.import_dmabuf = legacy_import_dmabuf,
 	.invoke = legacy_invoke,
+	.get_dsp_info = legacy_get_dsp_info,
 };
 EXPORT_SYMBOL_FOR_MODULES(qda_legacy_ops_table, "qda_fastrpc_shim");
diff --git a/drivers/accel/qda/qda_legacy_ops.h b/drivers/accel/qda/qda_legacy_ops.h
index 8235944dd35b..468d827e452b 100644
--- a/drivers/accel/qda/qda_legacy_ops.h
+++ b/drivers/accel/qda/qda_legacy_ops.h
@@ -69,6 +69,12 @@ struct qda_legacy_ops {
 	/** @invoke: Run a method on the DSP; takes ownership of each @args[i].obj */
 	int (*invoke)(struct qda_session *session, u32 handle, u32 sc,
 		      struct qda_legacy_invoke_arg *args);
+	/**
+	 * @get_dsp_info: Read one DSP capability attribute. The driver bounds
+	 * @attribute_id, so the caller does not. @session only names the DSP:
+	 * the attributes describe the device, not the session.
+	 */
+	int (*get_dsp_info)(struct qda_session *session, u32 attribute_id, u32 *capability);
 };
 
 extern const struct qda_legacy_ops qda_legacy_ops_table;

-- 
2.34.1


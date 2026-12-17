Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521410;
	b=Rl56PWFEZeof0buOB0u90MD2rHv1NQ5DfksR4j3Vy/oW4X6xrSjipYmldlt4Z0lNpxAa
	 5UbshxsgwbGNfAGPAgGeUleYn4mRc95aD0PUly3pwFNp2tx8adg7O5ZhIXNXkTOA/RqRA
	 YVnR1V7rK4gDHydhm9m6xcE5GGjb+JUWrbhbNp6qDvw9+cxbPGAuHv6Gu8V1sploUIRRs
	 7SsE0kMTTbLj/9FUSI+/JmKohl/iNZnqlewCHCYfCkYD41cctIs9SMmO+5ZKvZb+Turew
	 Fom2ahazAJhe18hwNYzwFrpFKkFFHtml3lZtO3buOCwM8BFw+ugQPzexduqnHyf2e/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9Gf+A3kSoXzeZAZ5v/P6N6YDenueFIau23C9LDZ0TbY=;
	b=wO+2WwaYQn+1/ua+kSnjitMHag93dvxDNWL9kaW+GnI434Sw1fNM9ww54CnrqRrVoxkX
	 8bqTKQ89VTQlrlg621FNQeDxzpFQBis09S613HoH/gXOk5lFzUmrLrV8tEumr+aqcTYyR
	 M27xjcqSAGEnlcM5C+tmHP40iiopABSwZGOM/OKIty3pefeFH1WomPPwHzOAsA+nOfeT+
	 RIo6w3ieYcJ78nu9b9NpxfZTKicecNcAA08fCtA05dLo27qKnS9j9IIQWFsiTqwT7tWNd
	 lkiFCw/5t2kc3IH5htoAU9bzURSS5ydgdT60AEpLvMB5Y9O/FpwwndKgP4SwN4smMrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnSi+h22;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I3VJYNU0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DD9606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 15:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14DD9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnSi+h22;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I3VJYNU0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFB6AD3963944
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 15:30:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Gf+A3kSoXzeZAZ5v/P6N6YDenueFIau23C9LDZ0TbY=; b=RnSi+h22PxAA6OT7
	mkzLPFuX2kyEYdhqw6rrA4z5yCY38DFltVyjiaSbLtwgki3SAJkABJpTMvsB0mYA
	PfwzKtqcAUfeL9efAO7z+331pMXiIxVEWjboEiIbpU4br8Tgl5h9CO5+mS+tWKZd
	5+Zcmock15S20w3PnBqoBsH2JT1f8fMHejK01mBNpQpk0N09M7U87CNb8oGe+lBx
	P3AoctD+NiaJLdWv2oBF3cLWQm9T/aeVI2/KgFdVsX57CyZRFf8RfCngmY1zDsc3
	GzjLFX4YjhPkpASUYBTKOpcOGC3eyBVWDciispUX5/Makms0Nu3wyj1eeTACUrBo
	e2DBLQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjsmu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 15:30:08 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd75efcf09so64216137.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 07:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797521406; x=1798126206; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Gf+A3kSoXzeZAZ5v/P6N6YDenueFIau23C9LDZ0TbY=;
        b=I3VJYNU0KOpDAmKxOyTVqtBP/sFaPl/5QeIzjp9j7iSj2RlPrxiKevhBtBULD4IBB7
         epZG5mtNlb+kONmGUBb9WdIRYg05vTFBAhtQ/tlLi9p7rbwQ7hyp8dPD9arKY0cBdiW2
         WrjhDKu2g3I4D5U2/ZPPsHQihvMhOvZFoyM2o70OWIjbuJ0VFMcH3MPXqCCOAucArT1n
         2iSbMfs8Ik0Ub4T6hiyKjGu59rJaWkJ9fenwl7jLw/FgSo0M7Tgay9AWaclzUtiyvgQB
         dct/1IPocNvLXEWy9DpiNbtS4WCvTGINcR6nH93ANEbrnqNzyjNeD5griU8fWlch79XD
         HwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521406; x=1798126206;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Gf+A3kSoXzeZAZ5v/P6N6YDenueFIau23C9LDZ0TbY=;
        b=ztP8I+J/kKWIz7DLd3PICrORa85foLcC9+bvJxnEGG+WSYT9ONzLx+ljE5nOy3qZLq
         fK3/Twy9fIm1WNXlePHThNUzOimO77xFk0Bx3lG0yVB5S67kuAKXV8SR7o/jHu+uaNs4
         QiUVLfbqZzgQKauoqTot9gylGTeF4mxX0nl1cXQaLtyPIvOojk7lDQ6F4VxEWCp6tlUo
         3rU9rqVs4ClT8DHT3cl5Hk1Gzdb1sTd1SstgBWmJrrWZMx4oVBOmAEwd9Brv5f5We6iP
         CI4YBYdo+yQCP/sMf9pA6D47z0YdnQwvTlnHfh+2NziH4QJ4nLc1Kq1yoDnvf8ZsoFf/
         RsaA==
X-Gm-Message-State: AB4q+uG5Uy96EguIXfzA/Qe5uNfmeZ4ywylvLo86j1f2ixjYcnjSpAVE
	Pd1x5XR+JCC6Iot7aaPyGTnWoD+GN2CJSajne163VTlgDbP7uffN0mvrGgJHEcUEe1OvQX3SRRw
	VU75RZKS22M+I/DXYx/nxrEiaZx3Cj9JAjE1G6ht+Z1Rv5uBa9swhCVeOuQ3Oc3jYWzKZ
X-Gm-Gg: AZFdTZd66W2RSoGGFkgLFhyYSTtuAfSfI6xW7sr4LMIJAUW+NF3nt6f0ZcdjbNHnk6u
	BekQSDcDzsNIvtevo5Zjhn/8EzCXa1/6PTXFHUlOX/7Gc1lwoS8gfJNonf3XngdR75cGjimltS1
	gvfUsexsitjz97OlExeGtFENvprVQAdOMcW7IqxYAFtIe0kUaaVOTcsYYPqdbnlQWu8sbeKElXy
	NxS9Gsoa4/3bBk7SLkRqxOm2L2scGrUFMIKwBKMU555gU46RECvFvOrzco8/eCwDcc8bbRldxXG
	7O4lzbz+w/k97ow8I5DLaa52/lDADAbugmnLBu9+VapI97W2ihHgeVuqRYHQEapIzr5jaAfvbS5
	PlCZRYzeyJ1KnsFWujBEZLLD/PkxRNe83+YnHzog0pM4kWmuA91mFoIiBI45bcIMb/smNB1Mx5d
	zs78WVC0HQzh1/seryGGt3aG2JCDpIO9NUrCwBkXPLQpS4FxItOwBEI3dlSTkJDr3vlgcxP6pL3
	Q==
X-Received: by 2002:a05:6102:a1cf:20b0:7dd:76d0:3a9b with SMTP id ada2fe7eead31-7dd76d045d4mr382411137.29.1797521405896;
        Thu, 17 Dec 2026 07:30:05 -0800 (PST)
X-Received: by 2002:a05:6102:a1cf:20b0:7dd:76d0:3a9b with SMTP id ada2fe7eead31-7dd76d045d4mr382355137.29.1797521405396;
        Thu, 17 Dec 2026 07:30:05 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm263171105e9.15.2026.12.17.07.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:30:04 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:29:58 +0100
Subject: [PATCH v2 2/2] misc: fastrpc: pin the module while a device file
 is open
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
Message-Id: <20261217-fastrpc-uaf-v2-2-e2a0130694cb@oss.qualcomm.com>
References: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
In-Reply-To: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1091;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=U8v3M56dQDOr5fbYcU7/JVUxSCaECCsaEwvasNyyvEw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrI//3dAfQ85pYyfaEzR6nCZPodFK7GjgNcaz3L
 IRUhZilGIWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayP/9wAKCRAFnS7L/zaE
 w+vTEACv6iuFEWBRw9oVdM2xuwPZ8G3F5XGKaFTYL2gB7I3iCz3959GrKBocTGctxXOOx8pDl42
 sJvqF8diVeLTx+PyuQ7G8he8TdP+fba4QKa02d2Vs7DskFyvPUO82RNvYgYzfnNTqfyo5K6Hg4k
 ro3HfIoruRl5qYhOdqn4il8hch8BLYcnG2RGk9XU9digtLsZHF8ilXDZpGWKvmBZnFctKYgbxqw
 IFkEugrFCsgOyb4/CzkNgTmviecdEldcpcc2+SkOnR4cqtGHDLBpZgvtT4/IXuy/BS/eBNG4Lar
 gOr8FHO8BOBDGehpH3b2jXnDx/BGNnqjFqGNvsXl/Y2v+bXyvdIV7GCAvyAd47snTvdwts2Gc9O
 VhDnNF5T4v2hieiG4AaFUdrU+9pAb6seq4uoQuX4WqFQa1H9TUCH0kYeKlI8h/z+coikfUvEQT/
 1pkZ2UVxtnpY0kjG6W2Mire4aicaREhXJW1ZsxsU70h3+UUa+wn5dc1tn9jkLr/FyQJziArz+DA
 xsKIa7CGyNMbFhErLdKaiSO6+MGNLZK/Kfiyz4UWBUwjY84O99nS0jrpxV+rsEg/a0i3bv6yu34
 71s88FEAdYd6+oZncHE3Tir6ewc57HZASl9sfK/FEcqHCgQR1xQoF3XeIpzv8D9AkhacXyqB80l
 9yEK27i1qrRTRPA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: UaCoMUxYZX1cc9pJpRwaLpYZc6cWQ_3P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX0s1lhcLRdAsp
 WCHwgdHjllJjHW9/YOcf0JmUvXrNeQYriQYRHEdS7R+B9HymEHCwDB04NX6kTl0NpM2aopRVZTD
 NzGUplHxMi1FqXb6TCSMGlZzMZjvlej6OkmceJB45zp+syuWluJ1jFuF3F16AFiV95n7kkQSqHO
 R+FYyc6PqQbVYfvT6ypE1DLJqLcBP35GU98pS9pOjpb12f4r/04c6FxEFWldmZv/VwGRI+8+Yjw
 Ss0c3TzRTok2Hj4vzcwGrNUDDuAtfkTlZ2JTe1xvxQ9e+x50iZDSPH8PDOeR/6Xxor2mI+C/c1J
 +uGG2INJ8ncGL04lkjrWQaKfzMuL2eI88j+OaVlnxRY0nukx8brIgm/vhIuBYiTJ1ZWfbGufrk+
 W8rPOgkfNAcbNLoT9uqUp676IjI4LdJeXKgF2kI62iZ2RlrNj4Wh45Am/z8xMuPz1FEgkxMs1P8
 CgOPJqx2NwMzy2RNHAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX07KNJtACP4M9
 JasPlWSprJlgmjNH2wi76yKQfHkq8zdNJvWcK4fXlW7ji4W6U1mVOSxzoGtDVAwbEd7hyv8uuGT
 2hzq3xtXjG8cp/P1dQxzj4nTdMLmhEk=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b240000 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=w2FnJ8ulBEEaZohKi74A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: UaCoMUxYZX1cc9pJpRwaLpYZc6cWQ_3P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170061

fastrpc_fops doesn't set .owner, so misc_open() doesn't take a module
reference for an open fastrpc file. The module can then be unloaded
while a user still holds the file and its buffers, and the final close
runs fastrpc_device_release() from freed module text.

Set the owner of the file operations.

Cc: stable@vger.kernel.org
Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index b93d441ff033a3102068490f46d9d08c0fe8a0f4..ea6adb265c75907ae204640093a1efd47b11a9d9 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2451,6 +2451,7 @@ static long fastrpc_device_ioctl(struct file *file, unsigned int cmd,
 }
 
 static const struct file_operations fastrpc_fops = {
+	.owner = THIS_MODULE,
 	.open = fastrpc_device_open,
 	.release = fastrpc_device_release,
 	.unlocked_ioctl = fastrpc_device_ioctl,

-- 
2.47.3


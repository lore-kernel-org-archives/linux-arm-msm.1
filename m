Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636059;
	b=UkSiro4sN9h5GcLQXFWR5Pi5GMg/EXW4ci4TZF53VdT9EheLkLtXFeOMJJ3DHdIBOd3w
	 HQLtnNy6Z8J+n4pnE2r/O7rFvpRxhr9sTNYWXeTcHp/sFLZZ8mfTYzRav3mWeqoqnxtN5
	 sdP4SzMT6x3Rj2WMjK603EzEQJSYTW8ghC1FTZ4aJ1UGRtiksJOSiqiOqdGmvhePQsd7N
	 bze10xXGKmmD9UBIhQhX3hPDqLvNOhQIwG1R5VtVSYysLVjj0LN1GoO14h6Un9OspeDty
	 aC969vXnKjQDrBjtZLFgGwR9AxhUdJKESOAuv1I6L1yExvr3d0YfABRCngI1nVMqfsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636059;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
	b=muKihDicYjOShHtlYa1g7LsWdotyZhD/uXIkB8WRS3JO8FmMdICzP4vCjjQ/P3MOZmn0
	 5OVh3F/abGoeJuG2bvygFwYuLNor4C08pPLkM6gPlZ8bQ50Wj7JIHQzpR5WMY55NN3+5t
	 0fYevawbiDLVOavgXmTt7tC4XIaf5amYlB2Zxq97Hp8ue9W6iIa5s90Pb83LrKaGvFCTN
	 PMoyaUi5AC5aOripTyfYBZIObcNNEcRsED40BxWDG9ykS+nDknKio2bCOSUE0+ghcL0LN
	 DLHdsbo945DDPNFhu6mL+KTkBwLWG+vVKHauoocLgumgRzsqLsZgRwzVuov2VBZ6HEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pARyfpdz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kfdmfI67;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E0C60A5BE5
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E0C60A5BE5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pARyfpdz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kfdmfI67
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jsLq2839526
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 09:34:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=pARyfpdzqmTpI6wm
	7fFoVyV95C4HXyj5kMJ/H7KMi8b7eK712EGuwauxB2DStZvcpJK4JSMDFFUkSPrh
	w+BgE5zNG5sjkdFwfoo+vNi1WinONUA2RLizU9uxp7COrzLgEyANLz55zzDfcZDO
	heFZB/vvv2B2UonMGql6tQivNUKe239ZX/CkrWR/fVfSHxwkylSDHlq+8NJwF6h8
	TqBWjKikeTV4yK1bbU9DMbSPyySJ88okRaJbs3F+3kBIh240CWpvgFtX2BXTh60l
	h0VmbnLK9JB7R+e0iuRc85hEW7a92EcsHq/13BniOuEdfXT/DFjG6XdKf4/YV6z2
	bhQ7mw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56pr3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:34:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so893456985a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636057; x=1797240857; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=kfdmfI679fc+RkeEhOFSTknSRAGtInz60PybRraA5Slz/nS8zAq+Pm+ELgEwab5CWL
         GTFmts4X+9bzgQoMQD1tx/696i2tU8f6ubbl3jE2RTWM6Sk6mUFdm2aYdMpsSiFk1UrY
         SSBG2fv6/2rMAPVSQl9YqwhZFvytvu2iCQLsxw3Op65PS51Ub6eNiMSobahTSrxO8MmI
         Cf6IcYLcsAAHm+0PCz+cWWN9PCZhuhsPmTVrBsEEknto628wTnsGii1Ma/zAYC1BFpGv
         awheFvSEKzTEqzv317ku/srfMejP3/1Hr63eQI2XPjsMyYJC98Yam8a22lcpkmQmA3U1
         Hn6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636057; x=1797240857;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=LUYocZHf/vdeX55e/eG1e12jzr5gHy+8b3266kug2L6QimrLVUGufAZQ9unh0zt4TF
         pyxJjFFVUFlVDgVst+CE2vXrHr39kr7+yf+eHavsdyuKMRfH3idQKCRkO7xJ8B/vp3fY
         TLjm9Ipjw2CTlWeB4jJfNhU+fJz2RzRTe404/oeXJb0F+w7Dy8kfCTM0n7Kt29QaNDdU
         fN96u0yXWmLL8RJqnCxhjiwVLg01ZjiqnNqi0OgiqvVZm6BNqXgpPLveeN9euNLBZsst
         rMmpy5SP2L0zSauYnAEhTVHKBVU86mdTRoq0L8JtClWJPrLyWR2uBZTYbyyBm08zAW5F
         oydg==
X-Forwarded-Encrypted: i=1; AL+hErGyFckU16uCc8ykU5w8Q2PmtS1VPCxnOr+4NsKm43Mn9qwFbdHXisXlbtvYPwoGX0t0hw05LEjoXIXbqN/H@vger.kernel.org
X-Gm-Message-State: APuU4Z+w/XN9NKlKV+E0gfnX/IYQCOPEjezoPeGXmrLuBXoIXrOj89g+
	FlTJ3Tnw/IEGJ+QYlessYe1pO7lgpfUWXLgMnSneO4ayufc/EIvArHMeH2tOr5PaaOQRD8mo8sI
	dhkaCoT1dBDhvCiXhgCXZPNBPg2A25vpJ3XWOxtr7oEwiEnQqRo8Qcp+GGOMSVO49o9kP
X-Gm-Gg: AZFdTZd+tYsM4Ctc7O6TGHoKtyyohWmODC2uePp7OxpcGnsFXA5YgxfqYIMlWe1mu/v
	JH0vp2bTrlsPB3ZjKyUjpiGan4xKoi5SRjmnTLpMh5YLNj+t307EUjbQ/iXA30aVCG6CmcGPsRi
	sKk5H2f446wKXQWt26n4Txu8fjCuGRf8rI9xlP4uUcK2pDetSpbuNZ610MXc/6zOwN5NHWeWSUq
	7qEaYZUWOOspbI8dhvROyeb/fjQJ4tR7lbDb/Hkp0Fr0wtGyFrnSFyyxXH9eql2qxIJxfpygtQ3
	lWPKOJM/d+6lGP7wdwD6riD8AZxVXHMBRX1ZOYYtrno92cUaoTIxWfF3dmBm49q2G0GrgmqFeUv
	ndIyssy3svnPhLzfW8l+E+yNbWUiekaxsWViq+Gdh9iBNBQMJq3fld63Z43ZEEhpt2Bq89wJAza
	EPDsYECBBxsM4ztvEM2XnJKg1G41xVoImpUE2ku3HhfMtlEpNofqCPPsz9nJZSun8=
X-Received: by 2002:a05:620a:2945:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94a82dfabc0mr1451250185a.54.1796636056642;
        Mon, 07 Dec 2026 01:34:16 -0800 (PST)
X-Received: by 2002:a05:620a:2945:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94a82dfabc0mr1451247285a.54.1796636056265;
        Mon, 07 Dec 2026 01:34:16 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17b54f3sm114325975e9.2.2026.12.07.01.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:34:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:34:05 +0100
Subject: [PATCH v15 1/2] crypto: qce - keep the device resumed until the
 request completes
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
Message-Id: <20261207-qce-fix-self-tests-v15-1-3724c40c8844@oss.qualcomm.com>
References: <20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com>
In-Reply-To: <20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com>
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2329;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=30DV3TatmaJGzEBckzy+MzOTswpOTB/KBoBu5D3va4g=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrFn2Sey0hzYgqtVZTBcNcNMbpkOvryOlCQn8k0
 0PZ0l77PbaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxZ9kgAKCRAFnS7L/zaE
 wyEVD/4n7FPBhVmp44B1VmS9Fo9ax2w88JN1Iprfu092cnHGXK3BOhqh1PcPkgarvJRsKP7D00t
 Q3GaXyn5A0AcrWXTF+3Z4FXsSi5zhMJZGaLkUDLhD33D/amzJhxpyova62naNDK514Bw72y9hKF
 W43XXzlWlA2uSpBraxve5GXwVg5aTmImPSp+r0gyvxRoGXPe4PDj5sGzTsLHTltNBrcswVbhTRC
 C1tnBMaK3p3+/MIL2uCA/Nyd3il+wYaoIoeB51eucNf0ARUBG/8BFR+E0EW5ZmItmyiVK8D4AXA
 5BeIoVrcgEzLfNlAUrMe+ixTQJVMcGZgcL0yYnX8hdde3w+llhFHf2dDUGcP8u28zhaS0McXBig
 mI04mLy7Ms5NIhCxedZib60KPIn/wKFxdL7vmaQgCv76Bc+6p0aogQhaJ4JV3tWli7OH74HtpMQ
 5WtNi+pwqMJomXg8j2VBw3N9wqfr0LygAj+NWJGu9YgFwyqUwL1yssIt6MVkHJxALZyszPRpKoK
 l3tnqKBIwNf8zeWbj+Fw9YzuIhnplLetPr5WS0CVGwXoC25wogVhRe294Ox8S26QbfUOQGwW+wk
 I0oR/Ew8RzKxzf647uOiCmjFokSHMLrw7rURXGMrqwXDejlDepJQQKmGSCrmfhuN5ZQLj+MIBC4
 jFv5y+54aCDLpMw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX3V92jLv8Ci4P
 oL0iIRDHSCplRAPXIdxVvxGTSU0ovPMbUWFdgxRAKwUlmLubk7Jy86GBhcxFDXpLarVwmaq/uzh
 QsPVJsvXpcyCzLuNjhlOwrBJp+P7aJs=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b167d99 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TP9iFuVVejLwt_J5TtEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: ucmlQqevw0MR_zNIQwJSTcA4E2YUKjFq
X-Proofpoint-ORIG-GUID: ucmlQqevw0MR_zNIQwJSTcA4E2YUKjFq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX3o3TR3rChHJO
 AJzuxFx1lfZOTdrcs5Q5yO01qbI4tyyGmEaaFaKJe865ZykCiHWrGxdnXnW946t9GAJwjlYeXyr
 B5cWdD7krTV3XvTN6eeMiDubdpBIJFNjNU9EQ9ofuNHHdQ7tQ9JD9JCf+gIgztAPpAenXPqHOL9
 3g3VXFwPcmOhEMXcgm4PYfWJR+FxgVIgWGz0KN/YFhxCc4IiehNbyWpxW6i/kFVu60tqJEgeKbg
 iVSGe8saOrTAzWCUI4wDR2g7c2jiBQg0ts2Hmlk95BFjTeo34OE90dDp+rf/qnKAwwTexU42gzq
 ZPA37GIj/uR36pk2G1oLq2qHeMmiGvHQcpFbLm9QGeaRuitxLoMU96pgsJT1UNg8+xbTZ363KS3
 SPNp2DXMWhveX2/cbqlzTVtRVNP8XjetzWzODZHj/QZCT5dfMM9ifLx12tEzMBGqeqWlY9AVghH
 xI49GUgE7rQg3T2L6Uw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

qce_handle_queue() only holds a runtime PM reference until it returns but
the request completes later from the DMA callback. Autosuspend can then
turn off the clocks and drop the interconnect vote while the transfer is
still in flight.

Take the reference before dispatching the request and release it in
qce_async_request_done() or on dispatch failure.

Cc: stable@vger.kernel.org
Fixes: 6f5569203bb6 ("crypto: qce - Add runtime PM and interconnect bandwidth scaling support")
Tested-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Tested-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index ddb4df3d227f801e566422491b488c5fcb777717..204e330f530946988b831201c2165b8420f73ee1 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -92,12 +92,7 @@ static int qce_handle_queue(struct qce_device *qce,
 			    struct crypto_async_request *req)
 {
 	struct crypto_async_request *async_req, *backlog;
-	int ret, err;
-
-	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(qce->dev, pm);
-	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
-	if (ret)
-		return ret;
+	int ret = 0, err;
 
 	scoped_guard(mutex, &qce->lock) {
 		if (req)
@@ -121,8 +116,21 @@ static int qce_handle_queue(struct qce_device *qce,
 			crypto_request_complete(backlog, -EINPROGRESS);
 	}
 
+	/*
+	 * The request completes asynchronously in qce_async_request_done().
+	 * Keep the device resumed until then, or autosuspend could gate the
+	 * engine clocks while the DMA is still in flight.
+	 */
+	err = pm_runtime_resume_and_get(qce->dev);
+	if (err) {
+		qce->result = err;
+		schedule_work(&qce->done_work);
+		return ret;
+	}
+
 	err = qce_handle_request(async_req);
 	if (err) {
+		pm_runtime_put_autosuspend(qce->dev);
 		qce->result = err;
 		schedule_work(&qce->done_work);
 	}
@@ -155,6 +163,7 @@ static int qce_async_request_enqueue(struct qce_device *qce,
 
 static void qce_async_request_done(struct qce_device *qce, int ret)
 {
+	pm_runtime_put_autosuspend(qce->dev);
 	qce->result = ret;
 	schedule_work(&qce->done_work);
 }

-- 
2.47.3


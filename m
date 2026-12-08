Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759825;
	b=zWceXGykCI3APuK8/7/gW5XSGdms2g9Li7ACuBX6OilHAtsqPmiou7xqV4gGmWObX9AR
	 FoLFY695wk+QHtR6ptKnBi623MEbh/r7nRIKrtXmHaa+mZS+RTDKOk4hApaumKzPfcen5
	 UwiPnqDNZWXZ7tBsZ5ZBYJt9GsTogtMx3GWzGiF8HMRBP0sl0bwojxkcA/Qs6xLEubRkY
	 z4O9aizYY71mNDuj/72B9kX6tPOGr/GYdiKuSHvELwLyvu95jNY70I0GqxW+NjgCFO87g
	 gXDuB7W6NjEYEMQwweXbWxKHRt+uhk3NY/cP237Bw4nz0hqsbcl6hTZc9CevkdJPRVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759825;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yrecNQz4gSY9Ql4W8QTJ2fA35r8PQ3RDEQLWLshM6+A=;
	b=rRyqRR2siZVlcKV6GiBSERwO5jSUrx2l0L2aKA6fl89Sg88Ei76Uo9ID68o0+lTBGx4r
	 2xrqJcPyyvw3O8lFVvRcob+0OXU4i51cmpMwUbZ9kZ2KPkPCU196BtvmzkuJGhcuAFsRc
	 jjmzCFMtizil8Sp4eR+WZ+8hPyWpy9Oycglb3i/nU+5EfKWFlq29ni461ItW8YgILW9yX
	 qnQ+ASQultw864iTbkEkGNxy+BntLhgMpi581eILg50oD5n1NCu0i7TiTm3SDKOC9ge2/
	 /pbkRBepAqEN5dygu+NAZqPFaaEJs6y6GgbotbkU8acs6RPBu4Nok9j+sU+/tINRhXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5BTjDeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmrL4I27;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25E9606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 19:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B25E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5BTjDeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmrL4I27
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqQJO1005173
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 19:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=yrecNQz4gSY
	9Ql4W8QTJ2fA35r8PQ3RDEQLWLshM6+A=; b=G5BTjDebqnuP47Hb8nWD/in7YjM
	dM/FzsQF4DI4M0RzlI6Z/L9YRHYgf69kzoIFaS0PSoyQmlAW/JafIKMegshq3I/3
	j6nOPSjnBJP0zTjI/imb4iIcBK0x5c1ML6x6D4zj+EYo0pVD0WXpCbXvaVZIO20+
	06GFhfY/SU+MY4KV9s4qkWTswTfM9wzUsfZGqLbNJAr+h9B0xeZBRrgWzv/W1fdj
	3noASpsrxQWjYIKIImVCOZTpRQ2sygswjNKiRlj8wrWX8iWiiGK4CyNw0aQUxU4f
	GqGbnTz9P+bpmybCRLEP3Bf8DUJEleLSvu0r5Ji05kBjeeq31p0kQhIaueQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekav9kwp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 19:57:03 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0651873abso2055625ad.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796759816; x=1797364616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yrecNQz4gSY9Ql4W8QTJ2fA35r8PQ3RDEQLWLshM6+A=;
        b=jmrL4I27NYMatmlQrFZRAEWiAFLuNBlXV3TuxhO6NWLmbiVUsij9R774mHBeIjCWza
         9iyViFevjpYYs1VWDt7OYpxTBiHfoF5Z5382m+89IaSdjJXdDCGCdLeTJH4NFp7A4Oww
         1+zpkciwMvy9pOioRPenEUXi0pDIcTtxRtRjhQwY+PXfeMH6Tu1YsOG0HZKxITBLTW2c
         3liZzgVJcGYVu+KDXMKY5oxx/i1Bhnqr7O4dHyIsaeomkKoVK9ZDjuibzlPR9FBy7F8/
         trTHG2ebzyf9CQ5iA9xkbjzdBdFZwWet9oa1dBxr8XgfRhvMIBUZkU594ALFUuOBmrid
         3ufA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759816; x=1797364616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yrecNQz4gSY9Ql4W8QTJ2fA35r8PQ3RDEQLWLshM6+A=;
        b=u8VfaqP4YRr3TYQfy6ngMmIfNYIJkghkhZ5t9D97AwLABJ8oUATlUxecN5IJP0KNjh
         imSV7Yxg3MQpl4RdIig57XeMEhuK/t9xdFoHD7POqqgGO33Q1qdZxmsx77mrt/K00EQ6
         o82DgS+U4t7eX5ezSqicPVRk/zxBtgSTNMkxtfn7f3/Qj+Qz1/s3AVagL+kffTDbN2Gq
         i2+aGjfiv3yoAKMLc6iK+/rmAO9HjPsuIV++WROlbkV04M5cwH4PpxU8Apy6Yt6Vc0Ix
         vop4Vze1mbbIFcKKK0hVZm709ywOaFLUkONqbw6E/VndWWGSanb3uPPQXrwInoLiZ4AZ
         Sttg==
X-Forwarded-Encrypted: i=1; AL+hErHbyzSd19Qe29UuYYUL7nlCDj9cBEMe/lLYHIts14LVK0/yVe+HEacUoM67rlR3RF79xBwO6D7+ZkgFTTkw@vger.kernel.org
X-Gm-Message-State: AB4q+uHaY+VTGZkBisiLqTzsdi+OPi1yueo0icBaN94V+v2SbMREzcES
	7exjTkRMpPyRc6ZNgaPBOHjxCf3d8cxh07O5YXOgx44t5EOFouNJ0JIEBZNQbNxfV2fCRNbIm+Z
	TDKeDvCvPY7N13uoVaN0TNvMPzRqaUajkGwoEJfzlJXjdWy9pDgnSVA7jEPZMvi4dIf/a
X-Gm-Gg: AZFdTZd/ZoYFgwdbZYfZ58NWCrSZ+HWAbALFDCodYtDPWXhuHWyY2f4pfzzuWBbguE9
	kEexHOq/AgO2qQ5DJAVg9pKYZpFtDMipKdEHP8MoG2/xHuffyTxNOgxdsAiQhxuZ9s+HXp2vxbh
	ckMFYLD0DMZE/y5mMF6kDQzvYC/W+6H6RsdKUkhV+4puBTTY2SVC4aK5nHj54Tkg7Q1do5Al+IB
	vEX98rfRqrO7wZadBz7GqdjvdfeBAdm8SbnoeeqfmCY2lzmKddmVXtu0n33gnCKJP8t2zbLP+sV
	AgNbAuUq8iYVe6GU3ASSqCwzmuEhetr0330ZeMAXR6Qeh6Ib6jB46G2uiZf4gaipN1smMyCUqMQ
	wrx7TsFvV9vuadiH8Ho70N5c0q2mEbn0MwjFiDVyr5vpJI5lXam7ypojpfiQ72iYWwTP8sQDDJC
	xKnO+OSLfP9ACfQ0j/HyxR4bgRhZdICIFuFgRtbrMuSh/vY8ts6SycU78=
X-Received: by 2002:a17:902:e943:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f42c34ab0bmr3402725ad.2.1796759816182;
        Tue, 08 Dec 2026 11:56:56 -0800 (PST)
X-Received: by 2002:a17:902:e943:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f42c34ab0bmr3402515ad.2.1796759815715;
        Tue, 08 Dec 2026 11:56:55 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3347a3sm1491925ad.1.2026.12.08.11.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:56:55 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: thermal: qcom-tsens: Document the Seca Temperature Sensor
Date: Wed,  9 Dec 2026 01:26:42 +0530
Message-ID: <20261208195642.929657-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179630525743.127483.4498258982260539674.b4-reply@b4>
References: <5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com> <179630525743.127483.4498258982260539674.b4-reply@b4>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MiBTYWx0ZWRfX8owue41sHwtZ
 3wQj2iQAT/OPvzz0DfGgkw0s1w3zYehIeYbXIUPbqPW+21qw/16957A+etBa+W90CST+uKV1Yob
 RVqIHUHJwLDgHZVpndJ5LqrAouGP9t/h1rCfcmZp+6/VuyIeyDIiH7jnojPL0gxNL6yREfOqJrn
 n8Sgwq0PzuK5iA7PGuRxKJmFksyKEfegaUyIwfkqEzcKyGI7YjYHmCLXcvwAcp7HIjNekooE9wg
 YsJApNoGny61W2ck4jSzxgkYGq4I/3SdRs3ndax+nQSAgNDqT9h0ZNAbpaRrVQnnd1IbhJP+8y3
 CtHmjCqfh41gNSAn/51sVNtrtEm33tb+r+PyRGMMs8+Vq7fq1Gg0o7XgR9kOgH4bbixD8bqDlwF
 Sl0lO0LA5UXs5oKYEV4x84Fpv6vrXqhJY6rz8AlbZG8hyNt7XGG7gz0csrPjf5D7p9dCjLGHIsu
 aa6ykq2TSJl6HL/KixQ==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b18610f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TL66iaURr4ayr_qNRisA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: ooC9ePFqNIoBqwozkOFZgrvN2tVn6gX_
X-Proofpoint-ORIG-GUID: ooC9ePFqNIoBqwozkOFZgrvN2tVn6gX_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MiBTYWx0ZWRfX9EF13otWsEg4
 1iZ/XlCxOmkapF1XLFK1GEZielusR1ShC/YlcaTL8wA1xV59CWVbzQWSml/9chGmItGb+S27gK6
 TOJWmYimCXXsXgAWssM3hOPwmygU3uA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080072

On Thu, Dec 03, 2026 at 02:40:57PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-02 17:45 +0530, Yadu M G wrote:
> > Seca is a Qualcomm automotive SoC.
> >
> > The Seca SoC device tree using this compatible will be posted
> > separately, once the bindings are in place.
>
> Same questions.

The SoC and board DTS using this compatible was posted the same day:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Sorry, my note made it look like it would only come later.

Yadu

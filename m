Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446713;
	b=Nwz0Vy7+J1kCquiNb5vJAGQyjEAzcGFBGklODIbDfDmqTJ1iDL8JIlploFAwk59NvQbU
	 lK/ArBXpvjXTUpwdjXwDIMs4YDuN7FekaDkntQ2OsEy63hB7wNZhc54jCKscxqJnsw8gi
	 +FDtfQV5v/4b/df1J0KH2HlDtTMLh6/WkKGt8vRq/pG1O9/h1iYL9gQbvHXXV15uHCd28
	 F/mX5QZOxHdM4Nouco3DfKGUpi+hSueUouXkgvRmrYH3xZZf5NlzLCfOx/ohsBHcfuFt6
	 D+zAExpaY0KDLzPNVaXmf/D5MigE2a5uJQz/2FURaWklrKMwo8zUsRD6MXYWtaMZt7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NhocWNF9gKJZb9WePsPvEOaxj16rpfnBsmCedhaQ7MA=;
	b=348TrlnROgFGhEBg5J73GBhqffdJv67so6xmLoBInZlNGNn0zLzGqw5R95w3I1eVhAXS
	 miNO4He2tpB13elBjm5VBk+wnBk9QlbBf3cGLZtBR6LfV5JPBM7wi7QWUfJtqXl9/a/WV
	 ufpucN7HfM6RU3UuHAe6lzp0xS77Vv3BfSXSDsoM+svrkFTpb1FwLT1M5gJGmD1P8LUWT
	 ru/NswbzwpcQ9DQWKdSi4ykO4acyImk6IfgH/AVq2oomJH5hUjqXCi90PpoQAwIHrUUPR
	 W7tYcvXgicwVVR5Q71wruDosUGMAclp+OHbN+Zw6nsj8yX+zIn6D6BS9plRKwvfwNfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6077MiY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Sfy7+J/p";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88436606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88436606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6077MiY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sfy7+J/p
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pGxK3749474
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:31:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NhocWNF9gKJZb9WePsPvEOaxj16rpfnBsmCedhaQ7MA=; b=R6077MiYxWw0HbJV
	JuwtaOQITciBe0ePdiPZlMz7bGBuuzOVzyazgb3MdYEahvT3YfJZ5VlfUupUuQd3
	Aa042WJuKYptNI4oNWPoK9IpMzhsQPg6yA453YgHKiFFYe3xeNUHxhT6DB+7cPX9
	zUGBcLxJjSkVJiU7Of670m1y9Lyn0She3je7QAC8Q04eC1yu8/bee0oJl8QGZIrz
	gKiw+NunoJ4N4f6I7yYLf4MCL+twr67HbK7yPvdGAGMkH5GxSqoDbmMJUglqpzlw
	gT/mCIdPXI3oBCHtVoBoPUYhMw9MuTeqhuRadKxxQHG1VC/l6BfMxthaNq83eMBQ
	nTRDHQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh4j5u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:31:51 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso4051605b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 00:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798446710; x=1799051510; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NhocWNF9gKJZb9WePsPvEOaxj16rpfnBsmCedhaQ7MA=;
        b=Sfy7+J/pU5zGtnF0fGrHIIzdki+hSqbDn2/ppKaXXxfE67XIoYJITedZ0wBiFHGSgp
         iWtDvCKWp6RInq6PbDLOBiaXDgp4QZSk6pUyV+9s4nuJCpVY0EGYt9uiKbwXIKTQcIwT
         jRHajTNLlywnrfOQAWCsVNGWcTPOw3Ah5vOc4OIfPI1Qs2b0IWHT55zN566I0p37Fs6C
         Sa0341WLYfkgYvoioR/a9A8iFD6fSr2kQ5xCB8HfgN1AWBuaCG36kLgzNlMNRViwYYjT
         gaP5eSA4H/xy1ARCsjn72v6/1sG+jIi1EfSNgo+ok3OqU6AocVdHoujO/v6tQ3Zu6CDo
         TzCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446710; x=1799051510;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NhocWNF9gKJZb9WePsPvEOaxj16rpfnBsmCedhaQ7MA=;
        b=OomcCgizkcHaTPAjORnb8bWDyil/MjstidQV0E5HvskU5JJvQYhf8aTad+ZvL9G31y
         rWiZXP02wpk8xwuCociQq/h2stDgENoRwT1TB97eqXQbzVr0YZOAPd4cCE3FveQr8E2q
         t51oKcMi1VkiHqntt0HAB7XHe9we6T1vyGzma395h5prKuwh2RWAi5bDW5dxi3Y861E9
         OZ46rW74sQm0KIsBqAPPuoFoFdZVjJnBBlZ4PFOmUW2b3ourihVnTsUtpcO/LLKp5qg3
         umoGNdAPwUeACpnH6ME8kxxJubaxAlOIyEQvJssxpgi5lNVjfEKYQGExOcQnql04YP0+
         ItrQ==
X-Forwarded-Encrypted: i=1; AL+hErEdy71K3bJ7cAeWSJUzb8CKDtHG8DDvCCaZeRF/G7XJMT3LC1qNi8AJPUfgv2Z15bz51VafJel5+BzvXOE5@vger.kernel.org
X-Gm-Message-State: AB4q+uFLjIo3IHFeO1+sQ5IFkCvNiZ+fybRG4yBOwcy0vV6cqHg2mBfO
	Tdc5KZURqAIbSOxrByxTxqNF7DxU1OQe/v5cuSKUWfasZCJII2wULZyI/SiRNiPMIdA792wWBpm
	WZLq/30F+zhBlS8dOkUMgyGHtTLpNkSCFZ9krZfTPJ9kXI3oJdPwycAOYFm8cvvsmpjNV
X-Gm-Gg: AZFdTZdWNKdeeEmbe2/s2u/jRbVNjnva0POI6PycBSOJch1Iv9eKpW5Bu3l2qFHrsyH
	t274lmm5Db01wqtGBzj1nwT7hrkqPObySkjFOiYGy6cDxMU62puAqkiK0T7n1TsB9rfVH8PqVPI
	016Di3/6SbL7Rz3A/87QF4qIfxh3dPXev5PYA91aSAOQdunNwbTf+n8tsI2zTfF1D6Ftk9JNLNC
	sU6ELQLn4+4vDrI51LK3c6dAB+/BRp0RTeFZbWh3s3Pc81iDurFxINJVkQu5NVEOaPH4yFTrsNL
	xpnMSpvT823tAWUFP2m34rmBv7U9bmcRQYsQ3KrBjUNGcHGBdK6ujt+PTT0xFB5OYRSTKcy57Pj
	Hk/zErXpQtVBTXMa2l9uqOxBnLtmaG8VkA9wpguXW/dttNdSxwD53q4RrFTQU7Y6J3qEeZQOtO3
	rlrSyD21EgCh4=
X-Received: by 2002:a05:6a00:a1b:b0:8dc:cd0c:9197 with SMTP id d2e1a72fcca58-8f274bc8144mr14885645b3a.8.1798446710211;
        Mon, 28 Dec 2026 00:31:50 -0800 (PST)
X-Received: by 2002:a05:6a00:a1b:b0:8dc:cd0c:9197 with SMTP id d2e1a72fcca58-8f274bc8144mr14885625b3a.8.1798446709703;
        Mon, 28 Dec 2026 00:31:49 -0800 (PST)
Received: from [10.64.69.173] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm19599703b3a.16.2026.12.28.00.31.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 00:31:49 -0800 (PST)
Message-ID: <592b9f5b-d804-42df-9629-ff7592ff9801@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:31:42 +0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/bridge: aux-hpd-bridge: replay last HPD status on
 hpd_enable
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>, 26rote@gmail.com
Cc: Laurent.pinchart@ideasonboard.com, airlied@gmail.com,
        andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org,
        jernej.skrabec@gmail.com, jonas@kwiboo.se,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        luca.ceresoli@bootlin.com, lumag@kernel.org,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        neil.armstrong@linaro.org, rfoss@kernel.org, simona@ffwll.ch,
        tzimmermann@suse.de
References: <20261129232930.353-1-26rote@gmail.com>
 <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
In-Reply-To: <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX8/uBvho33mdj
 JFZrUBKsVgguztwSthlrbHl5YnfjVAV6hWd54uHfl7I/yuv9A8rpHukV3WEcSpOGwxnXF95DcOv
 9FddJNBFlBdi4x8iGqWIp1bPfVd9XKOvad9fi2LvVu3/kCcSwwf26jVJMJL/YWLxv+zjr9HmXAu
 aNpnFDfw9EFtDI29jbWmVEHliJk3sDbiQ3cSV7JxAzSS5Np886oN6qaz5sqdhx7b2Iy58zAhzd4
 Ekp1SnQ9VS2epN7YHfx2gmdGjLZz5hpYgbe6xyRXMuJmzAA5ioidtjPdCFep8J1im36iPnFwqaU
 H16MpErZPy6cjqMn/GemNjXKPLfvPPBEgaUld0c2Qwm1EG3iCqQxwVo8p/wo1uAjs1ByRSjY7N1
 7jTz+Tw8B914nwTnPO/5DwkYN/Ioopg41/aU1l174DKVZh2Aa2Y9AUrj1bcQufLGoUh3bIrLqRH
 504iApKty1g1hIKl7Hw==
X-Proofpoint-ORIG-GUID: MxxcC6CHftpDZ0QVSiSKKsUSk8GwS1-t
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b321e77 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=maTbn_ODbrBSl1_CAPQA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfXzfhGIBaoFG2f
 ohB7pEjuslCZNbel0pzsAaUwTeYc8lJU/q8xZQO7YuX67aI2MGty2uxL2fxFWDlSS9jFXLbNhao
 fzGhW/Svr/jZBhKsAfqk+N3m7MW/ELk=
X-Proofpoint-GUID: MxxcC6CHftpDZ0QVSiSKKsUSk8GwS1-t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280032



On 12/26/2026 7:59 AM, Gianfranco Mariotti wrote:
> Hi Yongxing, Joonhoe,
> 
> We ran into the same issue on a QCS6490 board when cold-booting with a
> USB-C DisplayPort monitor already plugged in.
> 
> One thing we noticed while testing a fix locally is that caching
> last_status in struct drm_aux_hpd_bridge_data still leaves a window
> where the initial event can be lost. Because drm_aux_hpd_bridge_data is
> only allocated in drm_aux_hpd_bridge_probe(), if pmic_glink_altmode
> fires drm_aux_hpd_bridge_notify() before the aux_hpd_bridge driver
> probes, auxiliary_get_drvdata(adev) is still NULL and the notification
> is dropped on the early return.
> 
> Putting the cached status and lock in a small wrapper around struct
> auxiliary_device (allocated in devm_drm_dp_hpd_bridge_alloc()) avoids
> that and also gives a single mutex to serialize notify against the
> replay work and hpd_disable.
> 
> Yongxing, are you still planning to send a v2? If you don't have time at
> the moment, I'd be happy to send a v2 with your Co-developed-by.
> 
> Thanks,
> Gianfranco
Hi Gianfranco,

Thanks for the analysis. Please go ahead and send v2~

Thanks
Yongxing

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990002;
	b=CXyLnBLRpw8X8hu5nMRiO0j9wnyTA5cK75sW40J6noGiX2CO5cvlqYgjOZyYXLgJevRy
	 vxKDsi9tDjtKbj/fD/2BKEjhdl9IlcAMZiCiPzTRHqBPb7cTm3jSnKQEN5juG0JKOjloy
	 jQUF4PKcmZeSwUgMfas2DqqfeLgAkKwe6zw9T7EiIwItfXt5247joGmEjTn0MOSa7wT1Q
	 hKyOr4Y8oi9kpziUtXAZXOBOTXvX3PmKWJQKTB4c95enNoDxvuQTxRB6T4oN74pJeAGti
	 vv/P1uIfQtEVW904aijLGNt33gQTMSTXRZuROIyXdnSMqrsFG6j9FtQ8EuKpAk1rgew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990002;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=;
	b=jCC+jENjVEljf2P7ymB9CEkgqD7lHW+hBoHgb6CZiLA9NIg4pwT+NrcKZ9Pkn9nvTRrk
	 rnOyeQqribrRebYUxGJ/pZh+PeYmBhe067nQ6vXhdH5WaSrzGEjl54BmEWXLX2edkXkfH
	 pMzBC5y2NMvGhiY56HR2X7f+64XKXw6SJDaz1DIFrdoJJvysfuh3sm5VeHP8iQWDDpgC+
	 GhpWFNZtxwhfGDshYt+yAyxAn0iiYGqb0W6Kk+/81YvIcq3Efn5CB2wVxMRaQqSQQthzE
	 VKhZFcHrTq4Hxvw0prbfultEG1FEuMloVa3ex0Z5nYrVDrR75b3CNGvA8YBpn3gTYJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvegP5xq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2x+vmN6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B945606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B945606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvegP5xq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2x+vmN6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATKLYkb1547816
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=; b=UvegP5xqKZTwsLfG
	+K8jShwycjJmsxvVIxsMrdR9f2s2uSEvCsndbhRYx5MEzDJB3Ve6voTLXy3QavSY
	EtNlx8qw5EaNs6MU1bVwi4Fi7aU92kzlqa59wppsm2TVEWN4FdT8bNQIMMaLTLVN
	nftaO1Orc6LgmLO6XE5ln8DG6720pfxk4+FzT9QlcF8Od3R08hgQB6s1KLU4KHCI
	lrNkcrgSGs2L3uAXMeL/RX4gWHKbdByYJ5+2mdKsk9n8S7A2QYIQsVz53V5nvH8X
	TgKaek6BPi4K6ZZwex5i7KQ2BxooQlHrQR75yPZ4hCpIyGy1wRldcJYeSyWtTf+4
	YfS6qg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnem40m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:06:40 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so7010275ad.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 14:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795990000; x=1796594800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=;
        b=B2x+vmN6X8Jfm1/dydtlkML3D8NzTnjevQ2gtLJHhLqttWmiJrd5esP0gdtUnPUWid
         vIrItbgE2DSIHJCWun0ntgDCmlzA3HhRMrIzc9gYsB6W1k7sBpf8JJSMVjoQcnMDn2O5
         Z7JRPwe6cYw+qZQ7dX3r8tpvj2muuXFOztHHQY/HyMDP5nAPD/KA9Cs4+w2+5dJq3eld
         kWFkPOgSrNXYsUQvdBaDpr3UQE/HO6GV6c2uOblmfQdE8RNfCaRsSKtX6XpR6IkDO2VX
         Zt/USpVPvt/ucH2uEU5KEWZuO46MuLnUryBMf3mvh7upPM8Dt7QbReJuaLy+C7jvbCNm
         57ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990000; x=1796594800;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=;
        b=BlYDkfjkgHqSAiFhpsSy2pLcZ+JFkAtOFOoc4jm3l76GAOFKDIuCamp/sOYscn5q1L
         UNKFBAXG5UR+P5uaXbXKCz+wZkIuulIPxalv9g78VkwCWXhbXKbdkOo1OXFA/h3n3fr0
         d5KpobfdPuqf34tYi7ukuq3ykK46SAQNNNw0+K6RcRCcK0Vg2KNm6wbmdgCP0SOTblah
         Gu/+O/MqVHfYAfvyoSyCX7W47UU6flgAJ5fX1WxInHYl0SEQboATV5aQWRcPl0hn2GkN
         VZ0Km2thvmQkyw9EXO8sG9kITdCTUT9FuO5mFeDW3HLIGIllKo7QCv1Hc7VlcZALz3z3
         fFcQ==
X-Gm-Message-State: APuU4Z8o/knP9VDqUvTRVhlyeVmxO5osjE6rvbSCHHju7MtLvVS05yaX
	DsQ0ath5FQTujbc0NYUom4UbEgeJohMDWUdM76Fx25jtV/byTFm+k4vuK3myP+/FYhG/V+CYDYZ
	Q54tHbNNdY8dH2D0hRm+a7h7alcn054X/H868JwOhEUQxWBreKrY8iMgfU+R+Tj86Gzw=
X-Gm-Gg: AZFdTZf3xF9uMmI7wl5S/5v+3xDijHtLSLn2Z9pSCTkFhZ20ANaNXOFyjNRhGibmHpJ
	P/CP8jVYFRjuaM9TmwqUhPX2N2p5AZ77zgCls+4QOzNlTU1KT5iEpFwWVxMj5SOm/wa9lojmsdZ
	bVQGTpky/7iEBkiGcPiFVFolE9dWrXhIBueUpD7ZUPjnT45do/LsztV6M0i7A5MeZ9tU+E6cUhv
	vhqOsV97Ctq59ZQM49UWNwX0peyEK42rGnfsoDM3XBBTTRlxXYDdJ+J5eSimKH5ZeE/ihQXTA3M
	tOc3/rk8FigFS5BCKNzw/LkBRIhSuOHQlHyf8KI4yAtVOwMFI1duA3aHDqtQiVRaBXYWjBwJ8LC
	O829AR5KK8bIBHaOA9NvHXYOLjyr8gnhoZIwt3CTTT6bWZ9OMl0scAAiulxgQur3ZDkHL8Uilme
	6hB36g
X-Received: by 2002:a17:903:2b0f:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f03f181ee6mr319140055ad.54.1795989999736;
        Sun, 29 Nov 2026 14:06:39 -0800 (PST)
X-Received: by 2002:a17:903:2b0f:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f03f181ee6mr319139835ad.54.1795989999249;
        Sun, 29 Nov 2026 14:06:39 -0800 (PST)
Received: from [192.168.1.86] ([65.181.12.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm96567535ad.0.2026.11.29.14.06.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:06:38 -0800 (PST)
Message-ID: <70d0aca9-70a2-4e24-aded-511b4284568e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:06:33 +1100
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
Subject: Re: [PATCH v5 1/3] tee: qcomtee: Register qcom.tz.tpm service for
 discovery
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <20261120-tpm_qcom_driver-v5-1-3d9321ace107@oss.qualcomm.com>
Content-Language: en-US
From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261120-tpm_qcom_driver-v5-1-3d9321ace107@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: MfCNJeSEOdvbjoXiN2Sz2K1BLk0MHRjk
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0ca1f0 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Vx9KrvaR4AhdpYmLtaB/Kw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FIGAOsSgX-vrdh4HXBUA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA4OCBTYWx0ZWRfX97Hfriwts6Mi
 GcfISu0B5JZ3JqOmsKCc3vD98j2cG0cvD0NWxDQzVYPIDmWFMuomWRu80Fbn74JZ5VQWHoGHsty
 wfTdqtQV7fE0I3+j8aoO4/roEfHVZfyga4b7c5KSrnWWSZSFep9Un0bsXZIc1grJ3h2BSkO8wHz
 CDfJ7nObN4H4I/oKg5NaV9GM6kfyssswfwOoOkxguyKGv2DkUWEP256HWuT/Yxv+DDUVakC2Q+e
 iQ9wblqMASKoAXoPhU2IyTDI22pNKEqsheEJo74+ebAutV3mcA6LUay3+LgHGh0OuUzwjnEyW7X
 k401XA2u6TeEVF/CeXDbQsxT2D1g2r6yn0RXhjDidIY8uQmQX1RZVkg+FBIn1a0vnKlUpUQlPTk
 59s+Olh1edkloVfR0nv/cO/snzznwTNCXfU9mCaLAf9D+Rza4QGHKmSPSlGbWMD3qOR+dcbD0TZ
 qs3elE9f7P0XyDs69HQ==
X-Proofpoint-GUID: MfCNJeSEOdvbjoXiN2Sz2K1BLk0MHRjk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA4OCBTYWx0ZWRfX4JPFKuutmDOC
 HjrucoOg2KahzIwfWuBW3hXgZrHJbyj3n6UNGmgRqcTWd9WEJ9Ru06jekkGEz3SLfyirI7RxqrI
 yFocJXewRO9eZFSbDVRptFXS+TCy970=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290088

Hi,

On 11/20/2026 9:53 PM, Kuldeep Singh wrote:
> Add "qcom.tz.tpm" (QCOMTEE_TPM_UID) to qtee_services[] so the TPM TA
> is enumerated as a TEE-bus device, allowing a client driver to bind to
> it via its generated UUID.
> 
> Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---
>  drivers/tee/qcomtee/call.c        | 4 +++-
>  drivers/tee/qcomtee/qcomtee_msg.h | 2 ++
>  2 files changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
> index 96badaf98795..0c9fec95c9aa 100644
> --- a/drivers/tee/qcomtee/call.c
> +++ b/drivers/tee/qcomtee/call.c
> @@ -747,7 +747,9 @@ static const uuid_t qtee_service_uuid_ns = UUID_INIT(0xe1b48857, 0x6154, 0x49f9,
>  
>  static const struct qtee_service qtee_services[] = {
>  	{ "qcom.tz.uefisecapp",
> -	   QCOMTEE_UEFI_SEC_UID }
> +	   QCOMTEE_UEFI_SEC_UID },
> +	{ "qcom.tz.tpm",
> +	   QCOMTEE_TPM_UID }
>  };
>  
>  static void qtee_release_service(struct device *dev)
> diff --git a/drivers/tee/qcomtee/qcomtee_msg.h b/drivers/tee/qcomtee/qcomtee_msg.h
> index 9278a361dc70..9fff9dc5fffb 100644
> --- a/drivers/tee/qcomtee/qcomtee_msg.h
> +++ b/drivers/tee/qcomtee/qcomtee_msg.h
> @@ -106,6 +106,8 @@ union qcomtee_msg_arg {
>  #define QTEE_VERSION_GET_PATCH(x) ((x) >> 0 & 0xfffU)
>  
>  #define QCOMTEE_UEFI_SEC_UID            413
> +#define QCOMTEE_TPM_UID			81
> +
>  /* Response types as returned from qcomtee_object_invoke_ctx_invoke(). */
>  
>  /* The message contains a callback request. */
> 

Reviewed-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>

- Amir
